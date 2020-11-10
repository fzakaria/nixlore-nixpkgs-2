From: "jeff-hykin" <jeff-hykin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unixtools.logger fails on MacOS
Date: Tue, 10 Nov 2020 18:38:37 +0000
Message-ID: <103330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103330
X-GitHub-Login: jeff-hykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
![Screen Shot 2020-11-10 at 12 16 01 PM](https://user-images.githubusercontent.com/17692058/98714477-8de5c900-234e-11eb-995f-c0969443e0e8.png)
Fails without `--pure` as well

**To Reproduce**
See above

**Expected behavior**
No build error (or build error saying not available on MacOS)

**Screenshots**
See above

**Additional context**
There is a system logger on the path, but nix-shell obviously looses access with `--pure`
```
➜ which logger   
/usr/bin/logger
```
 `unixtools.wall` and `unixtools.logger`  are the only two packages in `unixtools` without a darwin version (they probably both fail in the same way)

"Cannot find command logger" (<- making this issue easier for others to find)

**Notify maintainers**

No maintainers ( @vcunat ), Patrick Hilhorst <git@hilhorst.be> was last git-blame but I'm not sure what his github username is or if he has one.

**Metadata**
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 16.7.0, macOS 10.12.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.7`
 - channels(jeffhykin): `""`
 - channels(root): `"nixpkgs-21.03pre246624.cfed29bfcb2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
Maintainer information:
```yaml
attribute:
- nixpkg.logger
- nixpkg.unixtools.logger
# probably also
- nixpkg.unixtools.wall

module:
# none
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103330
