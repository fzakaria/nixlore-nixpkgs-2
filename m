From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: isso: javascript files not generated during packaging
Date: Sun, 04 Jul 2021 22:05:39 +0000
Message-ID: <129277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129277
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The packaging of `isso` seems not generating the javascript files to run the commenting server.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-shell -p isso`
2. create a config file `isso.cfg`
```
[general]
; database location, check permissions, automatically created if not exists
dbpath = /home/asbachb/dev/tmp/isso/comments.db
; your website or blog (not the location of Isso!)
host = http://localhost:8080
```
3. `isso -c isso.cfg`
4. check for missing generated files
```
curl http://localhost:8080/js/config.js
curl http://localhost:8080/js/embed.min.js
```

**Expected behavior**
Be able to retrieve javascript files.

**Additional context**
see https://posativ.org/isso/docs/install/#install-from-source which indicates that `make init` is used to generate these files and/or `make js` for optimization.

**Notify maintainers**
@fgaz @Enteee 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.12.12, NixOS, 21.11pre299299.3a8d7958a61 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(asbachb): `"nixos-21.05pre286647.4518794ee53, nixos-20.09-20.09.4025.dc326c78a93"`
 - channels(root): `"nixos-21.11pre299299.3a8d7958a61, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
attribute:
* isso
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/129277
