From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Sun, 11 Jul 2021 02:20:55 +0000
Message-ID: <129506.c877730636@nixpkgs.nixlore.dev>
In-Reply-To: <129506@nixpkgs.nixlore.dev>
References: <129506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129506#issuecomment-877730636
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your help on this!

trying to test the original version on my machine fails
with
```
{ pkgs ? import <nixpkgs> { } }:

let
  original = mkScript ''
    local varSlice="$var[*]"
    case "''${!varSlice-}" in
      *" $pkg "*) return 0;;
    esac
    unset -v varSlice
  '';

  newVersion = mkScript ''
    local varSlice="$var[*]"
    case "''${!varSlice-}" in
      *" $pkg "*) return 0;;
    esac
   unset -v varSlice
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
      local var="''${!varRef}"
      unset -v varVar varRef

      ${snippet}

      eval "$var"'+=("$pkg")'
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

in
pkgs.runCommand "test"
{
  inherit testScript;
  nativeBuildInputs = [ pkgs.python3 pkgs.python3Packages.hypothesis ];
} "python3 \"$testScript\" && touch \"$out\""
```
I called it test.nix and just tried `nix-build test.nix`
the failure is
```
Traceback (most recent call last):
  File "/nix/store/hhx069zw2aqzcvi445x45ds6a3bhrkvf-test.py", line 3, in <module>
    from hypothesis import given, settings
  File "/nix/store/q1gsdhrfbjcli728lvqms66p4lp6fz5d-python3.8-hypothesis-5.30.0/lib/python3.8/site-packages/hypothesis/__init__.py", line 27, in <module>
    from hypothesis.entry_points import run
  File "/nix/store/q1gsdhrfbjcli728lvqms66p4lp6fz5d-python3.8-hypothesis-5.30.0/lib/python3.8/site-packages/hypothesis/entry_points.py", line 23, in <module>
    import pkg_resources
ModuleNotFoundError: No module named 'pkg_resources'
```
The problem with the test of wine is that I am on darwin, and so I can't build those wine packages.

If somebody can test https://github.com/NixOS/nixpkgs/pull/129903 I would be curious to know the result. @vcunat maybe?

Otherwise, if it's too much trouble, Feel free to revert the commit (ideally not the PR, but I would understand both).
