From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Wed, 03 Mar 2021 03:53:09 +0000
Message-ID: <112477.c789407851@nixpkgs.nixlore.dev>
In-Reply-To: <112477@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#issuecomment-789407851
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mkg20001 I think I have got it this time.
I used the following file to test
```
with import ../nixpkgs { };
let
  packages = beam.packagesWith beam.interpreters.erlang;
  src = builtins.fetchGit {
    url = "ssh://git@github.com/mozilla/reticulum";
    rev = "5f216106aef34a1953a5e9b90f09ee096f4d5e01";
  };

in
packages.buildMix {
  name = "reticulum";
  version = "0.0.1";

  mixEnv = "prod";
  depsSha256 = "sha256-EmVS+vry0cg1N/ODLtJ27t/OnJr2Ock3B9PapGempLA=";
  inherit src;
  buildEnvVars = {
    DATABASE_URL = "";
    SECRET_KEY_BASE = "";
  };
  defaultEnvVars = false;
  nativeBuildInputs = lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.CoreServices ];
}
```

The commit I used is the latest master commit. Please not that it doesn't compile because of a compile error in their code.
If you find a commit that works, it should work.
I don't think you need the buildEnvVars, I just copied and pasted.

If anybody has some feedback, I would be curious. I think we should be able to merge after one last round of review.

@hauleth Thanks a ton again. This PR has your code all over.
