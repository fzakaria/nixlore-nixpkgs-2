From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup.sh: fix faulty array inclusion condition
Date: Sun, 11 Jul 2021 04:59:19 +0000
Message-ID: <129903.c877741742@nixpkgs.nixlore.dev>
In-Reply-To: <129903@nixpkgs.nixlore.dev>
References: <129903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129903#issuecomment-877741742
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix expression
```nix
{ pkgs ? import <nixpkgs> {} }:

let
  original = mkScript ''
    local var="''${!varRef}"
    unset -v varVar varRef
    local varSlice="$var[*]"
    case "''${!varSlice-}" in
      *" $pkg "*) return 0;;
    esac
    unset -v varSlice
    eval "$var"'+=("$pkg")'
  '';

  newVersion = mkScript ''
    local emptyArray=()
    local -n var="''${!varRef:-emptyArray}"
    for el in "''${var[@]}"; do
      if [[ "$el" = "$pkg" ]]; then
        return 0
      fi
    done
    var+=("$pkg")
  '';

  mkScript = snippet: pkgs.writeScript "find-inputs.sh" ''
    #!${pkgs.stdenv.shell}
    set -e
    set -o pipefail

    declare -a pkgsBuildBuild pkgsBuildHost pkgsBuildTarget
    declare -a pkgsHostHost pkgsHostTarget
    declare -a pkgsTargetTarget

    declare -a pkgBuildAccumVars=(pkgsBuildBuild pkgsBuildHost pkgsBuildTarget)
    declare -a pkgHostAccumVars=(pkgsHostHost pkgsHostTarget)
    declare -a pkgTargetAccumVars=(pkgsTargetTarget)

    declare -a pkgAccumVarVars=(pkgBuildAccumVars \
      pkgHostAccumVars pkgTargetAccumVars)

    findInputs() {
      local -r pkg="$1"
      local -ri hostOffset="$2"
      local -ri targetOffset="$3"

      # Sanity check
      (( "$hostOffset" <= "$targetOffset" )) || exit -1

      local varVar="''${pkgAccumVarVars[$hostOffset + 1]}"
      local varRef="$varVar[\$targetOffset - \$hostOffset]"

      ${snippet}
    }

    someOtherVar=abc
    shift
    while [ $# -ge 3 ]; do
      set -x
      findInputs "$1" "$2" "$3"
      set +x
      shift 3
    done

    declare -p pkgsHostHost pkgsHostTarget
    declare -p pkgsTargetTarget

    declare -p pkgBuildAccumVars
    declare -p pkgHostAccumVars
    declare -p pkgTargetAccumVars

    declare -p pkgAccumVarVars
  '';

  testScript = pkgs.writeText "test.py" ''
    from string import ascii_letters
    from subprocess import run
    from hypothesis import given, settings
    import hypothesis.strategies as st

    @given(st.lists(st.tuples(
      st.one_of(
        st.text(alphabet=ascii_letters, min_size=1),
        *map(st.just, [
          'someOtherVar', 'pkgAccumVarVars', 'pkgBuildAccumVars',
          'pkgHostAccumVars', 'pkgTargetAccumVars', 'pkgsBuildBuild',
          'pkgsBuildHost', 'pkgsBuildTarget', 'pkgsHostHost',
          'pkgsHostTarget', 'pkgsTargetTarget',
        ]),
      ),
      st.integers(-1, 1),
      st.integers(-1, 1)
    ), min_size=1))
    @settings(max_examples=1000)
    def test_find_inputs(data):
      args = []
      for word, hoff, toff in data:
        args += [word, str(hoff), str(toff)]
      oldout = run(["${original}", '--'] + args, capture_output=True)
      newout = run(["${newVersion}", '--'] + args, capture_output=True)
      if oldout.stdout == newout.stdout and \
         oldout.returncode == newout.returncode:
        return

      msg = '\n' \
        f'\nOld stdout:\n{oldout.stdout.decode()}' \
        f'\nNew output:\n{newout.stdout.decode()}' \
        '\n' \
        f'\nOld stderr:\n{oldout.stderr.decode()}' \
        f'\nNew stderr:\n{newout.stderr.decode()}'
      raise AssertionError(msg)

    test_find_inputs()
  '';

in pkgs.runCommand "test" {
  inherit testScript;
  nativeBuildInputs = [
    pkgs.python3 pkgs.python3Packages.hypothesis
    pkgs.python3Packages.setuptools
  ];
} "python3 \"$testScript\" && touch \"$out\""
```
Output:
```
Falsifying example: test_find_inputs(
    data=[('someOtherVar', 0, 0), ('someOtherVar', 0, 0)],
)
Traceback (most recent call last):
  File "/nix/store/sf68z9hhfpip1riz0rps8zd1pxvb8f43-test.py", line 38, in <module>
    test_find_inputs()
  File "/nix/store/sf68z9hhfpip1riz0rps8zd1pxvb8f43-test.py", line 7, in test_find_inputs
    st.one_of(
  File "/nix/store/47xpv2gjvy070c8s2gikbhly8gyy837w-python3.8-hypothesis-6.14.0/lib/python3.8/site-packages/hypothesis/core.py", line 1180, in wrapped_test
    raise the_error_hypothesis_found
  File "/nix/store/sf68z9hhfpip1riz0rps8zd1pxvb8f43-test.py", line 36, in test_find_inputs
    raise AssertionError(msg)
AssertionError: 

Old stdout:
declare -a pkgsHostHost=([0]="someOtherVar" [1]="someOtherVar")
declare -a pkgsHostTarget
declare -a pkgsTargetTarget
declare -a pkgBuildAccumVars=([0]="pkgsBuildBuild" [1]="pkgsBuildHost" [2]="pkgsBuildTarget")
declare -a pkgHostAccumVars=([0]="pkgsHostHost" [1]="pkgsHostTarget")
declare -a pkgTargetAccumVars=([0]="pkgsTargetTarget")
declare -a pkgAccumVarVars=([0]="pkgBuildAccumVars" [1]="pkgHostAccumVars" [2]="pkgTargetAccumVars")

New output:
declare -a pkgsHostHost=([0]="someOtherVar")
declare -a pkgsHostTarget
declare -a pkgsTargetTarget
declare -a pkgBuildAccumVars=([0]="pkgsBuildBuild" [1]="pkgsBuildHost" [2]="pkgsBuildTarget")
declare -a pkgHostAccumVars=([0]="pkgsHostHost" [1]="pkgsHostTarget")
declare -a pkgTargetAccumVars=([0]="pkgsTargetTarget")
declare -a pkgAccumVarVars=([0]="pkgBuildAccumVars" [1]="pkgHostAccumVars" [2]="pkgTargetAccumVars")


Old stderr:
+ findInputs someOtherVar 0 0
+ local -r pkg=someOtherVar
+ local -ri hostOffset=0
+ local -ri targetOffset=0
+ ((  0 <= 0  ))
+ local varVar=pkgHostAccumVars
+ local 'varRef=pkgHostAccumVars[$targetOffset - $hostOffset]'
+ local var=pkgsHostHost
+ unset -v varVar varRef
+ local 'varSlice=pkgsHostHost[*]'
+ case "${!varSlice-}" in
+ unset -v varSlice
+ eval 'pkgsHostHost+=("$pkg")'
++ pkgsHostHost+=("$pkg")
+ set +x
+ findInputs someOtherVar 0 0
+ local -r pkg=someOtherVar
+ local -ri hostOffset=0
+ local -ri targetOffset=0
+ ((  0 <= 0  ))
+ local varVar=pkgHostAccumVars
+ local 'varRef=pkgHostAccumVars[$targetOffset - $hostOffset]'
+ local var=pkgsHostHost
+ unset -v varVar varRef
+ local 'varSlice=pkgsHostHost[*]'
+ case "${!varSlice-}" in
+ unset -v varSlice
+ eval 'pkgsHostHost+=("$pkg")'
++ pkgsHostHost+=("$pkg")
+ set +x

New stderr:
+ findInputs someOtherVar 0 0
+ local -r pkg=someOtherVar
+ local -ri hostOffset=0
+ local -ri targetOffset=0
+ ((  0 <= 0  ))
+ local varVar=pkgHostAccumVars
+ local 'varRef=pkgHostAccumVars[$targetOffset - $hostOffset]'
+ emptyArray=()
+ local emptyArray
+ local -n var=pkgsHostHost
+ var+=("$pkg")
+ set +x
+ findInputs someOtherVar 0 0
+ local -r pkg=someOtherVar
+ local -ri hostOffset=0
+ local -ri targetOffset=0
+ ((  0 <= 0  ))
+ local varVar=pkgHostAccumVars
+ local 'varRef=pkgHostAccumVars[$targetOffset - $hostOffset]'
+ emptyArray=()
+ local emptyArray
+ local -n var=pkgsHostHost
+ for el in "${var[@]}"
+ [[ someOtherVar = \s\o\m\e\O\t\h\e\r\V\a\r ]]
+ return 0
+ set +x
```
