From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: watchman: huge closure with `boost.dev` dependence
Date: Sat, 12 Aug 2023 06:48:25 +0000
Message-ID: <248660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248660
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The [watchman](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/watchman/default.nix) closure is _huge:_
```console
$ nix path-info -Sh nixpkgs#watchman
/nix/store/6i3xggwm49wban90kz6w7xc4jvqqln1y-watchman-2023.01.30.00	 600.3M
```
due to the `gcc` & `boost` dependence:
```console
$ nix path-info -rsh nixpkgs#watchman | sort -hk2 | tail -3
/nix/store/6i4vwgsiqp8jd8pb8cgf99sx8081rmsj-icu4c-73.2              	  37.7M
/nix/store/jhflvwr40xbb0xr6jx4311icp9cym1fp-python3-3.10.12         	  83.0M
/nix/store/b9574608lqarxg01fsz15kcxyrawzwzh-boost-1.81.0-dev        	 145.1M
/nix/store/1x1q5sqa0ilbi8fz7aayk02pjy5g7jhh-gcc-12.3.0              	 208.3M
```
It seems that the `gcc` dependency here is due to the python binding:
```console
$ nix why-depends --all --precise nixpkgs#watchman nixpkgs#gccForLibs.outPath
/nix/store/6i3xggwm49wban90kz6w7xc4jvqqln1y-watchman-2023.01.30.00
    → /nix/store/1x1q5sqa0ilbi8fz7aayk02pjy5g7jhh-gcc-12.3.0
└───nix/store/jhflvwr40xbb0xr6jx4311icp9cym1fp-python3-3.10.12/lib/python3.10/site-packages/pywatchman/bser.cpython-310-x86_64-linux-gnu.so: …7-8-dev/include/bits./nix/store/1x1q5sqa0ilbi8fz7aayk02pjy5g7jhh-gcc-12.3.0/lib/gcc/x86_64-unkno…
```
### Steps To Reproduce

Installing watchman adds another `406.06 MiB` to my system, as reported by `nix-tree`.

### Expected behavior

**Note:** updated to respond to some comments by aaronjheng in the PR linked below.

- Many runtime dependencies can be removed, as indicated by the AUR [source](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=watchman) & [binary](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=watchman-bin) packages. However, I don't know how to do that...
- [The upstream binary](https://github.com/facebook/watchman/releases) is tiny, with a size < 10 M. It is statically-linked though. However, when there is such a storage overhead, should we consider static linking as well? Or is there a nixpkgs policy against it? Sorry in advance if it's a noob question...

### Notify maintainers

@cstrahan @kylesferrazza

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m" | sed -E "s|$HOME|\$HOME|g"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.41-1-MANJARO, Manjaro Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `$HOME/.nix-defexpr/channels/nixpkgs`

$ nix registry list | grep nixpkgs | grep user
user   flake:nixpkgs github:NixOS/nixpkgs/0bab81e6319eb418e1509fe4b88401a022f3bf99
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248660
