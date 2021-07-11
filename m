From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Sun, 11 Jul 2021 02:28:15 +0000
Message-ID: <129506.c877731133@nixpkgs.nixlore.dev>
In-Reply-To: <129506@nixpkgs.nixlore.dev>
References: <129506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129506#issuecomment-877731133
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your help!
Now I'm getting
```
Falsifying example: test_find_inputs(
    data=[('A', 0, 0)],
)
Unreliable test timings! On an initial run, this test took 433.83ms, which exceeded the deadline of 200.00ms, but on a subsequent run it took 16.85 ms, which did not. If you expect this sort of variability in your test timings, consider turning deadlines off for this test by setting deadline=None.
Traceback (most recent call last):
  File "/nix/store/hhx069zw2aqzcvi445x45ds6a3bhrkvf-test.py", line 38, in <module>
    test_find_inputs()
  File "/nix/store/hhx069zw2aqzcvi445x45ds6a3bhrkvf-test.py", line 7, in test_find_inputs
    st.one_of(
  File "/nix/store/q1gsdhrfbjcli728lvqms66p4lp6fz5d-python3.8-hypothesis-5.30.0/lib/python3.8/site-packages/hypothesis/core.py", line 1143, in wrapped_test
    raise the_error_hypothesis_found
  File "/nix/store/q1gsdhrfbjcli728lvqms66p4lp6fz5d-python3.8-hypothesis-5.30.0/lib/python3.8/site-packages/hypothesis/core.py", line 1112, in wrapped_test
    state.run_engine()
  File "/nix/store/q1gsdhrfbjcli728lvqms66p4lp6fz5d-python3.8-hypothesis-5.30.0/lib/python3.8/site-packages/hypothesis/core.py", line 774, in run_engine
    self.execute_once(
  File "/nix/store/q1gsdhrfbjcli728lvqms66p4lp6fz5d-python3.8-hypothesis-5.30.0/lib/python3.8/site-packages/hypothesis/core.py", line 637, in execute_once
    self.__flaky(
  File "/nix/store/q1gsdhrfbjcli728lvqms66p4lp6fz5d-python3.8-hypothesis-5.30.0/lib/python3.8/site-packages/hypothesis/core.py", line 847, in __flaky
    raise Flaky(message)
hypothesis.errors.Flaky: Hypothesis test_find_inputs(data=[('A', 0, 0)]) produces unreliable results: Falsified on the first call but did not on a subsequent one
```
with the following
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
  nativeBuildInputs = [ pkgs.python3 pkgs.python3Packages.hypothesis pkgs.python3Packages.setuptools ];
} "python3 \"$testScript\" && touch \"$out\""
```
