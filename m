From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: masterpdfeditor: Cannot download from any mirror
Date: Thu, 06 May 2021 12:23:31 +0000
Message-ID: <121913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121913
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
On NixOS 20.09, I get:
```console
$ nix-env -iA nixos.masterpdfeditor
replacing old 'masterpdfeditor-5.6.09'
installing 'masterpdfeditor-5.6.09'
these derivations will be built:
  /nix/store/0hmzbqfz8vbbbjp6z5jv5a8dn0dsfh4h-master-pdf-editor-5.6.09-qt5.amd64.tar.gz.drv
  /nix/store/n9szkw8271772qk9ps77idw1a2lf93nv-masterpdfeditor-5.6.09.drv
building '/nix/store/0hmzbqfz8vbbbjp6z5jv5a8dn0dsfh4h-master-pdf-editor-5.6.09-qt5.amd64.tar.gz.drv'...

trying https://code-industry.net/public/master-pdf-editor-5.6.09-qt5.amd64.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download master-pdf-editor-5.6.09-qt5.amd64.tar.gz from any mirror
builder for '/nix/store/0hmzbqfz8vbbbjp6z5jv5a8dn0dsfh4h-master-pdf-editor-5.6.09-qt5.amd64.tar.gz.drv' failed with exit code 1
cannot build derivation '/nix/store/n9szkw8271772qk9ps77idw1a2lf93nv-masterpdfeditor-5.6.09.drv': 1 dependencies couldn't be built
error: build of '/nix/store/n9szkw8271772qk9ps77idw1a2lf93nv-masterpdfeditor-5.6.09.drv' failed
```
The problem lasts for at least a couple of days already.

**To Reproduce**
1. Try
   ```console
   $ nix-env -iA nixos.masterpdfeditor
   ```
**Expected behavior**
Should install

**Notify maintainers**
@cmcdragonkai, @flokli.

**Metadata**
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.114-hardened1, NixOS, 20.09.4034.a565a2165ab (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(alexey): `"unstable-21.05pre287094.c5173fe2085"`
 - channels(root): `"nixos-20.09.4055.eb7e1ef185f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  masterpdfeditor
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121913
