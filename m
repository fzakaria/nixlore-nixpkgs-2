From: "jollheef" <jollheef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: z3: missing Z3Config.cmake
Date: Sun, 27 Oct 2024 14:04:40 +0000
Message-ID: <105358.c2440037036@nixpkgs.nixlore.dev>
In-Reply-To: <105358@nixpkgs.nixlore.dev>
References: <105358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105358#issuecomment-2440037036
X-GitHub-Login: jollheef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just in case anyone will need it, here's the simplest version without bindings:

```nix
let
  z3-cmake = pkgs.stdenv.mkDerivation rec {
    pname = "z3";
    version = "4.13.3";

    src = pkgs.fetchFromGitHub {
      owner = "Z3Prover";
      repo = pname;
      rev = "z3-${version}";
      sha256 = "sha256-odwalnF00SI+sJGHdIIv4KapFcfVVKiQ22HFhXYtSvA=";
    };

    postPatch = ''
      substituteInPlace z3.pc.cmake.in \
        --replace '$'{exec_prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@ \
        --replace '$'{prefix}/@CMAKE_INSTALL_INCLUDEDIR@ @CMAKE_INSTALL_FULL_INCLUDEDIR@ \
    '';

    nativeBuildInputs = with pkgs; [
      cmake
    ];

    buildInputs = with pkgs; [
      python3
    ];
  };
in {
  ...
}
```

I suppose we'll be able to switch the current z3 derivation to CMake once https://github.com/Z3Prover/z3/pull/7254 is merged.
