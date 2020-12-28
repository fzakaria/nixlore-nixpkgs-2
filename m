From: "fishy" <fishy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: We should make all .desktop files executable
Date: Mon, 28 Dec 2020 19:31:28 +0000
Message-ID: <107826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107826
X-GitHub-Login: fishy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Without making .desktop files executable, KDE/Plasma blocks the running of them for security reasons.

I'm using nixpkgs with Debian+KDE, I used nixpkgs to install 3 packages with .desktop files:
```
$ ll ~/.nix-profile/share/applications/
total 12K
lrwxrwxrwx 1 fishy fishy  96 Dec 31  1969 darktable.desktop -> /nix/store/qcxc00pmfr0qrn9mgml8b48jsbkkjvf4-darktable-3.4.0/share/applications/darktable.desktop
lrwxrwxrwx 1 fishy fishy  97 Dec 31  1969 firefox.desktop -> /nix/store/mfwp4l6gdg783l65nv90yn595wixi8di-firefox-bin-84.0.1/share/applications/firefox.desktop
lrwxrwxrwx 1 fishy fishy 105 Dec 31  1969 thunderbird.desktop -> /nix/store/nw2c4pqn2vkv7dhs4vy0c9611p339agq-thunderbird-bin-78.6.0/share/applications/thunderbird.desktop
```
Among them, only the firefox one is executable:
```
$ ll /nix/store/mfwp4l6gdg783l65nv90yn595wixi8di-firefox-bin-84.0.1/share/applications/firefox.desktop
-r-xr-xr-x 1 fishy fishy 302 Dec 31  1969 /nix/store/mfwp4l6gdg783l65nv90yn595wixi8di-firefox-bin-84.0.1/share/applications/firefox.desktop
```
The other 2 are not:
```
$ ll /nix/store/qcxc00pmfr0qrn9mgml8b48jsbkkjvf4-darktable-3.4.0/share/applications/darktable.desktop
-r--r--r-- 1 fishy fishy 3.2K Dec 31  1969 /nix/store/qcxc00pmfr0qrn9mgml8b48jsbkkjvf4-darktable-3.4.0/share/applications/darktable.desktop
$ ll /nix/store/nw2c4pqn2vkv7dhs4vy0c9611p339agq-thunderbird-bin-78.6.0/share/applications/thunderbird.desktop
-r--r--r-- 1 fishy fishy 333 Dec 31  1969 /nix/store/nw2c4pqn2vkv7dhs4vy0c9611p339agq-thunderbird-bin-78.6.0/share/applications/thunderbird.desktop
```
I have no problem running firefox from KDE's launcher feature (I think that's called KRun), but when I try to run the other 2 KDE would complain (the screenshots are taking darktable as an example):

![image](https://user-images.githubusercontent.com/78183/103238450-9fcffb00-48ff-11eb-906e-a092db1bc5eb.png)
![image](https://user-images.githubusercontent.com/78183/103238441-98a8ed00-48ff-11eb-9a35-8e1aa37050ae.png)

Searching the error message in KDE code, I found 2 occurrences of them:

https://github.com/KDE/kio/blob/6d98246cb1bdfdb5b39388c069ded589fa2db0b1/src/gui/applicationlauncherjob.cpp#L138-L155

https://github.com/KDE/kdelibs/blob/1c5b25966136b6099665477616fb4d38a98fd7ef/kio/kio/krun.cpp#L963-L978

Looking at the code, my understanding is that because the `Exec` line inside the `.desktop` files are on absolute path:
```
$ grep Exec /nix/store/qcxc00pmfr0qrn9mgml8b48jsbkkjvf4-darktable-3.4.0/share/applications/darktable.desktop
Exec=/nix/store/qcxc00pmfr0qrn9mgml8b48jsbkkjvf4-darktable-3.4.0/bin/darktable %U
TryExec=/nix/store/qcxc00pmfr0qrn9mgml8b48jsbkkjvf4-darktable-3.4.0/bin/darktable
```
KDE's security policy dictates that the `.desktop` file must also be executable or it refuses to run it.

As a result, I think we should make all `.desktop` files executable to improve KDE compatibility.

**To Reproduce**
Steps to reproduce the behavior:
1. ...
2. ...
3. ...

**Expected behavior**
A clear and concise description of what you expected to happen.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.0-5-amd64, Debian GNU/Linux, noversion`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 - channels(fishy): `"nixpkgs-21.03pre260073.ad13f0e569c"`
 - nixpkgs: `/home/fishy/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107826
