From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Tue, 22 Jun 2021 11:43:09 +0000
Message-ID: <127736.c865911904@nixpkgs.nixlore.dev>
In-Reply-To: <127736@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#issuecomment-865911904
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adding the dependencies to allowedRequisites lead me to the next failure
```
❯ nix log /nix/store/kwb08d6ikz5hqkn2l83j2ap91953mfp0-gawk-5.1.0.drv
+ source '/nix/store/rl2wxq8qakzgxh1hslggk6vn7xgq5g5w-bootstrap-stage3-stdenv-darwin/setup'
+ export SHELL='/nix/store/yynw6wnds9q3kzbald33cia3prmd3qmy-bash-oil/bin/bash'
+ initialPath='/nix/store/6jysbyhc43sjvfiyh1bpvi1n3zbz212r-bootstrap-tools'
+ defaultNativeBuildInputs='/nix/store/4q88vhj678qfp5zz72k2vkmxfh6qn0h5-xz-5.2.5-bin /nix/store/mjjy30kxz7
+ defaultBuildInputs='/nix/store/h7ryjlg66nzh253m98zpcf6f8fjf09nc-swift-corefoundation /nix/store/yynw6wnd
+ export NIX_ENFORCE_NO_NATIVE=1
+ export NIX_ENFORCE_PURITY=1
+ export NIX_IGNORE_LD_THROUGH_GCC=1
+ unset SDKROOT
+ export gl_cv_func_getcwd_abort_bug=no
+ stripAllFlags=' '
+ export PATH='/nix/store/yynw6wnds9q3kzbald33cia3prmd3qmy-bash-oil/bin:/path-not-set'
+ export PATH_LOCALE='/nix/store/a37a66i5xl1ad3cdxsyjapcwhc0wa83x-adv_cmds-119-locale/share/locale'
+ export NIX_DONT_SET_RPATH_FOR_BUILD=1
+ export NIX_DONT_SET_RPATH=1
+ export NIX_NO_SELF_RPATH=1
+ export MACOSX_DEPLOYMENT_TARGET=10.12
+ set -eu
+ set -o pipefail
+ (( "${NIX_DEBUG:-0}" >= 6 ))
+ ':' 'out info man'
+ trap exitHandler EXIT
+ export SOURCE_DATE_EPOCH=
+ ':' 315532800
+ shopt -s nullglob
+ PATH=''
+ HOST_PATH=''
+ '[' '/nix/store/6jysbyhc43sjvfiyh1bpvi1n3zbz212r-bootstrap-tools' '=' '/' ']'
+ addToSearchPath PATH '/nix/store/6jysbyhc43sjvfiyh1bpvi1n3zbz212r-bootstrap-tools/bin'
+ addToSearchPathWithCustomDelimiter ':' PATH '/nix/store/6jysbyhc43sjvfiyh1bpvi1n3zbz212r-bootstrap-tools
+ local delimiter=':'
+ local varName=PATH
+ local dir='/nix/store/6jysbyhc43sjvfiyh1bpvi1n3zbz212r-bootstrap-tools/bin'
+ [[ -d "$dir" && "${!varName:+${delimiter}${!varName}${delimiter}}" \ ...
+ export PATH='/nix/store/6jysbyhc43sjvfiyh1bpvi1n3zbz212r-bootstrap-tools/bin'
+ '[' -z '' ']'
+ addToSearchPath HOST_PATH '/nix/store/6jysbyhc43sjvfiyh1bpvi1n3zbz212r-bootstrap-tools/bin'
+ addToSearchPathWithCustomDelimiter ':' HOST_PATH '/nix/store/6jysbyhc43sjvfiyh1bpvi1n3zbz212r-bootstrap-
+ local delimiter=':'
+ local varName=HOST_PATH
+ local dir='/nix/store/6jysbyhc43sjvfiyh1bpvi1n3zbz212r-bootstrap-tools/bin'
+ [[ -d "$dir" && "${!varName:+${delimiter}${!varName}${delimiter}}" \ ...
+ export HOST_PATH='/nix/store/6jysbyhc43sjvfiyh1bpvi1n3zbz212r-bootstrap-tools/bin'
+ unset i
+ (( "${NIX_DEBUG:-0}" >= 1 ))
+ '[' -z '/nix/store/yynw6wnds9q3kzbald33cia3prmd3qmy-bash-oil/bin/bash' ']'
+ BASH='/nix/store/yynw6wnds9q3kzbald33cia3prmd3qmy-bash-oil/bin/bash'
+ export CONFIG_SHELL='/nix/store/yynw6wnds9q3kzbald33cia3prmd3qmy-bash-oil/bin/bash'
+ '[' -z '' ']'
+ export shell='/nix/store/yynw6wnds9q3kzbald33cia3prmd3qmy-bash-oil/bin/bash'
+ runHook preHook
...skipping...
+ local hook=
+ _eval '_callImplicitHook 0 failureHook'
+ eval '_callImplicitHook 0 failureHook'
+ _callImplicitHook 0 failureHook
+ local def=0
+ local hookName=failureHook
+ declare -F failureHook
+ type -p failureHook
type: 'failureHook' not found
+ '[' -n '' ']'
+ return
+ return
+ '[' -n '' ']'
+ exit 1
```

The offending function is the following
```
# Run the named hook, either by calling the function with that name or
# by evaluating the variable with that name. This allows convenient
# setting of hooks both from Nix expressions (as attributes /
# environment variables) and from shell scripts (as functions). If you
# want to allow multiple hooks, use runHook instead.
_callImplicitHook() {
    local def="$1"
    local hookName="$2"
    if declare -F "$hookName" > /dev/null ; then
        "$hookName"
    elif type -p "$hookName" > /dev/null ; then
        source "$hookName"
    elif [ -n "${!hookName:-}" ]; then
        eval "${!hookName}"
    else
        return "$def"
    fi
    # `_eval` expects hook to need nounset disable and leave it
    # disabled anyways, so Ok to to delegate. The alternative of a
    # return trap is no good because it would affect nested returns.
}
```

since osh has errexit set by default and type fails, I think that is the problem here.
I'm going to try replacing the `> /dev/null` with `|| false`
