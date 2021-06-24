From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Thu, 24 Jun 2021 02:33:24 +0000
Message-ID: <127736.c867286383@nixpkgs.nixlore.dev>
In-Reply-To: <127736@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#issuecomment-867286383
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've solved it with the following code
```
    # check if $pkgs is in the array referenced by var
    case "${var}[@]" in
        *" $pkg "*) return 0 ;;
    esac
```
the next error seems to be different, so I would think it's a correct solution.
Although I'm a bit mixed on this one, I see also several statements like
```
[[ "${allPlatOffsets[*]}" = *"$targetOffsetNext"* ]]
```
Perhaps that is a better way of checking inclusion.
I'm going to research a little more on arrays before moving on to the next one

Here is the next error
```
local varName=_XDG_DATA_DIRS
+ export _PATH='/nix/store/85jd7nxhp2w2x64xf21iqx61p8nyh5pi-xz-5.2.5-bin/bin'
+ [[ "$hostOffset" -le -1 ]]
+ addToSearchPath _XDG_DATA_DIRS '/nix/store/85jd7nxhp2w2x64xf21iqx61p8nyh5pi-xz-5.2.5-bin/share'
+ [[ -d "$dir" && "${!varName:+${delimiter}${!varName}${delimiter}}" \ ...
+ export _PATH='/nix/store/85jd7nxhp2w2x64xf21iqx61p8nyh5pi-xz-5.2.5-bin/bin'
+ local dir='/nix/store/85jd7nxhp2w2x64xf21iqx61p8nyh5pi-xz-5.2.5-bin/share'
+ [[ -d "$dir" && "${!varName:+${delimiter}${!varName}${delimiter}}" \ ...
+ [[ "$hostOffset" -eq 0 && -d "$pkg/bin" ]]
+ local delimiter=':'
+ local varName=_PATH
+ local dir='/nix/store/85jd7nxhp2w2x64xf21iqx61p8nyh5pi-xz-5.2.5-bin/bin'
+ [[ -f "$pkg/nix-support/setup-hook" ]]
+ [[ "$hostOffset" -le -1 ]]
+ addToSearchPathWithCustomDelimiter ':' _XDG_DATA_DIRS '/nix/store/85jd7nxhp2w2x64xf21iqx61p8nyh5pi-xz-5.2.5-bin/share'
+ local delimiter=':'
+ local varName=_XDG_DATA_DIRS
+ local dir='/nix/store/85jd7nxhp2w2x64xf21iqx61p8nyh5pi-xz-5.2.5-bin/share'
+ addToSearchPath _XDG_DATA_DIRS '/nix/store/85jd7nxhp2w2x64xf21iqx61p8nyh5pi-xz-5.2.5-bin/share'
+ addToSearchPathWithCustomDelimiter ':' _XDG_DATA_DIRS '/nix/store/85jd7nxhp2w2x64xf21iqx61p8nyh5pi-xz-5.2.5-bin/share'
+ activatePackage '/nix/store/mjjy30kxz775bhhi6j9phw81qh6dsbrf-move-docs.sh' -1 0
+ local pkg='/nix/store/mjjy30kxz775bhhi6j9phw81qh6dsbrf-move-docs.sh'
+ local -r hostOffset=-1
+ local delimiter=':'
+ local -r targetOffset=0
+ [[ -d "$dir" && "${!varName:+${delimiter}${!varName}${delimiter}}" \ ...
+ [[ "$hostOffset" -eq 0 && -d "$pkg/bin" ]]
+ [[ -f "$pkg/nix-support/setup-hook" ]]
+ (( "$hostOffset" <= "$targetOffset" ))
+ '[' -f '/nix/store/mjjy30kxz775bhhi6j9phw81qh6dsbrf-move-docs.sh' ']'
+ source '/nix/store/mjjy30kxz775bhhi6j9phw81qh6dsbrf-move-docs.sh'
+ [[ -d "$dir" && "${!varName:+${delimiter}${!varName}${delimiter}}" \ ...
+ export _PATH='/nix/store/85jd7nxhp2w2x64xf21iqx61p8nyh5pi-xz-5.2.5-bin/bin'
+ [[ "$hostOffset" -le -1 ]]
+ activatePackage '/nix/store/mjjy30kxz775bhhi6j9phw81qh6dsbrf-move-docs.sh' -1 0
+ local pkg='/nix/store/mjjy30kxz775bhhi6j9phw81qh6dsbrf-move-docs.sh'
+ local varName=_XDG_DATA_DIRS
  preFixupHooks+=(_moveToShare)
  ^~~~~~~~~~~~~~~
/nix/store/mjjy30kxz775bhhi6j9phw81qh6dsbrf-move-docs.sh:5: fatal: Undefined variable 'preFixupHooks'
```
for this last error, I wonder if it's just a matter of declaring the preFixupHooks variable as an array at the top of setup.sh. There are already many variables declared there it looks like
```
# Hooks

declare -a envBuildBuildHooks envBuildHostHooks envBuildTargetHooks
declare -a envHostHostHooks envHostTargetHooks
declare -a envTargetTargetHooks

declare -a pkgBuildHookVars=(envBuildBuildHook envBuildHostHook envBuildTargetHook)
declare -a pkgHostHookVars=(envHostHostHook envHostTargetHook)
declare -a pkgTargetHookVars=(envTargetTargetHook)

declare -a pkgHookVarVars=(pkgBuildHookVars pkgHostHookVars pkgTargetHookVars)
```
