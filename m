From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.buildNpmPackage fails to build registry correctly
Date: Wed, 24 May 2023 00:24:03 +0000
Message-ID: <225586.c1560289562@nixpkgs.nixlore.dev>
In-Reply-To: <225586@nixpkgs.nixlore.dev>
References: <225586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225586#issuecomment-1560289562
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That lockfile with the following derivation seems to work fine:

```nix
{ lib
, buildNpmPackage
, pkg-config
, python3
, vips
}:

buildNpmPackage {
  pname = "voting-center-backend";
  version = "0.1.0";

  src = ./.;

  npmDepsHash = "sha256-aTQTuPChhArof+nERtXMqVQooPV2belLYNL9S8q5htw=";

  npmFlags = [ "--legacy-peer-deps" ];

  nativeBuildInputs = [ pkg-config python3 ];
  buildInputs = [ vips ];
}
```

Perhaps it was fixed in one of the recent `buildNpmPackage`-related PRs?

Are you still having issues?
