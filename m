From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildCrystalPackage doesn't link amber properly
Date: Tue, 09 Aug 2022 00:13:18 +0000
Message-ID: <185740.c1208748357@nixpkgs.nixlore.dev>
In-Reply-To: <185740@nixpkgs.nixlore.dev>
References: <185740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185740#issuecomment-1208748357
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds here (although some of the tests fail):

┌────
│ { crystal, fetchFromGitHub, pkg-config, sqlite }:
│ 
│ crystal.buildCrystalPackage rec {
│   pname = "amber";
│   version = "1.2.2";
│ 
│   format = "shards";
│ 
│   src = fetchFromGitHub {
│     owner = "amberframework";
│     repo = pname;
│     rev = "v${version}";
│     hash = "sha256-gYg1Slsa2VaLhsvssc7xvfZPDExBTn316y7OmpN6l2o=";
│   };
│ 
│   shardsFile = ./amber-shards.nix;
│   lockFile = ./amber-shard.lock;
│ 
│   nativeBuildInputs = [ pkg-config ];
│ 
│   buildInputs = [ sqlite ];
│ 
│   options = [ "--verbose" ];
│ }
└────
