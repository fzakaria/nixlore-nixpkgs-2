From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Wed, 10 Mar 2021 02:35:23 +0000
Message-ID: <112477.c794765251@nixpkgs.nixlore.dev>
In-Reply-To: <112477@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#issuecomment-794765251
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mkg20001 I managed to build reticulum successfully now with the following nix file
```
with import ../nixpkgs { };
let
  packages = beam.packagesWith beam.interpreters.erlang;
  src = builtins.fetchGit {
    url = "ssh://git@github.com/mozilla/reticulum";
    rev = "5f216106aef34a1953a5e9b90f09ee096f4d5e01";
  };

  pname = "reticulum";
  version = "0.0.1";
  mixEnv = "prod";

  mixDeps = packages.fetchMixDeps {
    pname = "mix-deps-${pname}";
    inherit src mixEnv version;
    sha256 = "sha256-cfs1i5nCCnyhi82SFBO3m65pu4pxh6O9qd9VwoelnQI=";
  };

in
packages.buildMix {
  inherit src pname version mixEnv mixDeps;
  defaultEnvVars = false;
  nativeBuildInputs = lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.CoreServices ];
}
```

@minijackson can you please try again, it should work now.

The last question to figure out is whether or not to make that mixDeps variable mandatory or not.

Let me know.
