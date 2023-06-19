From: "kcalvinalvin" <kcalvinalvin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perf data converter
Date: Mon, 19 Jun 2023 05:27:06 +0000
Message-ID: <193745.c1596528702@nixpkgs.nixlore.dev>
In-Reply-To: <193745@nixpkgs.nixlore.dev>
References: <193745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193745#issuecomment-1596528702
X-GitHub-Login: kcalvinalvin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone still looking for this, I was able to build the package with the below:
```
with import <nixpkgs> {};

let
  system = stdenv.hostPlatform.system;
in
buildBazelPackage rec {
  pname = "perf_data_converter";
  version = "0.1.0";

  src = fetchFromGitHub {
    owner = "google";
    repo = pname;
    rev = "b1c2b82a8ec75b016c36da31c845491c75b9adae";
    sha256 = "s0h2rQ9Py5a054kYhVZ4R7IzDczJj3QM3RNv6Vnv1qE=";
  };

  nativeBuildInputs = [
    elfutils
    libcap
  ];

  bazel = bazel_6;
  bazelTargets = [ "//src:perf_to_profile" ];

  fetchConfigured = false;
  fetchAttrs = {
    sha256 = {
      x86_64-linux = "sha256-hl6lIC+QlXEWng1xfaF3bBMS/f9i34vy2fJ1JOJU5+A=";
    }.${system} or (throw "No hash for system: ${system}");
  };

  buildAttrs = {
    installPhase = ''
      mkdir -p "$out/bin"
      ls bazel-bin/src

      install bazel-bin/src/perf_to_profile $out/bin
    '';
  };

  meta = with lib; {
    description = "Tool to convert Linux perf files to the profile.proto format used by pprof.";
    license = licenses.bsd3;
    homepage = "github.com/google/perf_data_converter";
    maintainers = with maintainers; [ kcalvinalvin ];
  };
}
```
I could make a PR if anyone else is still interested
