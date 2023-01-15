From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openmodelica: (silently) builds without 3d animation support in OMEdit
Date: Sun, 15 Jan 2023 13:15:17 +0000
Message-ID: <210909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210909
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Installing `openmodelica.combined` (e.g. via `home.packages`) results in a generally working OM install, but *Simulate with Animation* (for e.g. multibody models) is not available.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install `openmodelica.combined` from `nixpkgs` (`22.11` or `unstable`)
2. run `OMEdit`

### Expected behavior
A clear and concise description of what you expected to happen.

One of:
1. out-of-the-box 3d animation support (I *thought* I had successfully ran `OM` from `nixpkgs` like this, but I'm not so sure anymore, or which version it might have been)
2. a build error if this is technically currently broken
3. optional build flag(s) to force this functionality, and fail on build if this cannot be satisfied

### Screenshots
If applicable, add screenshots to help explain your problem.

![image](https://user-images.githubusercontent.com/17690377/212541656-3b3171f3-f62c-44b8-92d9-ffe556769791.png)

"Normally" `Simulate with 3D Animation` would also be available here:

![image](https://user-images.githubusercontent.com/17690377/212543512-57f80c68-6abc-458a-89c6-fe5b4645a822.png)

### Additional context

The package is built from source (for `nixpkgs-22.11`) because it depends on an *insecure* `qtwebkit` which needs to be enabled with `nixpkgs.config.permittedInsecurePackages = [ "qtwebkit-5.212.0-alpha4" ];` to be able to install it at all.

In the build logs there are errors related to files not found, but these are ignored, and the resulting build is functional but without 3D animation capability.

One (exemplary) log snippet (there are several similar errors):
```
mkdir -p /nix/store/49jvwjn40a9a8gyf2yyywxz4f5k11zx2-omshell-1.18.0/share/omc/scripts /nix/store/49jvwjn40a9a8gyf2yyywxz4f5k11zx2-omshell-1.18.0/share/omc/java
echo Installing OpenModelica...
Installing OpenModelica...
# Application directory (OSX)
if [ "" = ".app" ]; then cp -a "/build/OpenModelica-49be4fa/build"/Applications/* /Applications/MacPorts/; fi
# Binaries
cp -a "/build/OpenModelica-49be4fa/build"/bin/* /nix/store/49jvwjn40a9a8gyf2yyywxz4f5k11zx2-omshell-1.18.0/bin
# Libraries
cp -a "/build/OpenModelica-49be4fa/build"/lib/* /nix/store/49jvwjn40a9a8gyf2yyywxz4f5k11zx2-omshell-1.18.0/lib
# Includes
cp -a "/build/OpenModelica-49be4fa/build"/include/* /nix/store/49jvwjn40a9a8gyf2yyywxz4f5k11zx2-omshell-1.18.0/include
cp: cannot stat '/build/OpenModelica-49be4fa/build/include/*': No such file or directory
make: [Makefile:168: install] Error 1 (ignored)
# License
cp -p OMCompiler/COPYING /nix/store/49jvwjn40a9a8gyf2yyywxz4f5k11zx2-omshell-1.18.0/share/doc//omc/
# Documents
test ! -e "doc" || cp -p doc/*.pdf /nix/store/49jvwjn40a9a8gyf2yyywxz4f5k11zx2-omshell-1.18.0/share/doc//omc/
cp -p "/build/OpenModelica-49be4fa/build"/share/doc/omc/testmodels/* /nix/store/49jvwjn40a9a8gyf2yyywxz4f5k11zx2-omshell-1.18.0/share/doc//omc/testmodels/
cp: cannot stat '/build/OpenModelica-49be4fa/build/share/doc/omc/testmodels/*': No such file or directory
make: [Makefile:173: install] Error 1 (ignored)
# man pages
# cp -p "/build/OpenModelica-49be4fa/build"/share/man/man1/*.gz /nix/store/49jvwjn40a9a8gyf2yyywxz4f5k11zx2-omshell-1.18.0/share/man//man1/
# Shared data
cp -a "/build/OpenModelica-49be4fa/build"/share/omc/*.* "/build/OpenModelica-49be4fa/build"/share/omc/runtime /nix/store/49jvwjn40a9a8gyf2yyywxz4f5k11zx2-omshell-1.18.0/share/omc/
cp: cannot stat '/build/OpenModelica-49be4fa/build/share/omc/*.*': No such file or directory
cp: cannot stat '/build/OpenModelica-49be4fa/build/share/omc/runtime': No such file or directory
make: [Makefile:177: install] Error 1 (ignored)
```
**Unrelated:**
The `update-src-libs.sh` script seems to be broken, i.e. it is not (simply) feasible to update libs (which was mainly an issue when I quickly tried to update the package to `1.20`).

### Notify maintainers

@balodja

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.3-zen1, NixOS, 22.11 (Raccoon), 22.11.20230113.e285dd0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - nixpkgs: `/nix/store/ra5h7ra8n0azcqmb7jqj78pvp83bm4rv-mzcwbklb85avl9x9by53nknmpyzldlgq-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210909
