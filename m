From: "madetara" <madetara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: passExtensions.pass-import not working due to breaking change in pykeepass
Date: Tue, 17 Nov 2020 20:17:27 +0000
Message-ID: <104088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104088
X-GitHub-Login: madetara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

[pass-import](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/security/pass/extensions/import.nix) fails to run with following error:
```
[x] Error: Importing keepass, missing required dependency: pykeepass
You can install it with:
  'sudo apt-get install python3-pykeepass', or
  'pip3 install pykeepass'
```
It's likely related to this [issue](https://github.com/roddhjav/pass-import/issues/121) and should be fixed by upgrading pass-import version

But it's a major version upgrade which brings a lot of breaking changes, so I decided to make an issue prior to creating a patch

**To Reproduce**
Steps to reproduce the behavior:
1. Install `pass` with `pass-import` package
2. Install `python3` with `pykeepass` package
3. Create empty keepass database (e.g. using `pykeepass.create_database()`)
4. run `pass import keepass <database_name>`

**Expected behavior**
No error

**Notify maintainers**

Tagging @Mic92 as last person who upgraded the version

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.77, NixOS, 20.09.1784.29e9c10750e (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09.1784.29e9c10750e"`
 - channels(madetara): `"home-manager, nixos-20.09.1818.98e46cec92f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
passExtensions.pass-import
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104088
