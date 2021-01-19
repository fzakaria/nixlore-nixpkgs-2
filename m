From: "ashkan-leo" <ashkan-leo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gperftools: can't be installed in mac OS (blocking mongodb)
Date: Tue, 19 Jan 2021 06:22:03 +0000
Message-ID: <109903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109903
X-GitHub-Login: ashkan-leo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.
I can't install mongodb in mac OS. I get the following errors when using nix shell
```
checking how clang reports undeclared, standard C functions... configure: error: in `/private/tmp/nix-build-gperftools-2.8.drv-0/gperftools-2.8':
configure: error: cannot detect from compiler exit status or warnings
See `config.log' for more details
builder for '/nix/store/31v0wys0dz9clxyvjx3lc3jrnwnl3iqh-gperftools-2.8.drv' failed with exit code 1
cannot build derivation '/nix/store/zgxzf15h0dbbp9rr04kklgaflqk6pd20-mongodb-3.4.24.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/z25i9ykzh4s75l6q1dffqyvdl9nnyckk-lorri-keep-env-hack-nix-shell.drv': 1 dependencies couldn't be built
error: build of '/nix/store/z25i9ykzh4s75l6q1dffqyvdl9nnyckk-lorri-keep-env-hack-nix-shell.drv' failed
```
and the following if I do a vanilla install `nix-env -i mongodb`
```
checking how clang reports undeclared, standard C functions... configure: error: in `/private/tmp/nix-build-gperftools-2.8.drv-0/gperftools-2.8':
configure: error: cannot detect from compiler exit status or warnings
See `config.log' for more details
builder for '/nix/store/31v0wys0dz9clxyvjx3lc3jrnwnl3iqh-gperftools-2.8.drv' failed with exit code 1
cannot build derivation '/nix/store/zgxzf15h0dbbp9rr04kklgaflqk6pd20-mongodb-3.4.24.drv': 1 dependencies couldn't be built

```
**To Reproduce**
try installing mongodb by `nix-env -i mongodb` and observe the error.
**Expected behavior**
Should be able to install mongodb on mac os.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**
@kevincox @mohe2015 @timokau @dasJ @Mic92

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.2.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixpkgs-20.09pre236005.2b7c0dcdaab"`
 - channels(ashkanaleali): `"darwin, home-manager, nixpkgs-21.03pre264143.7d71001b796, nixpkgs-unstable-21.03pre264143.7d71001b796"`
 - nixpkgs: `/Users/ashkanaleali/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109903
