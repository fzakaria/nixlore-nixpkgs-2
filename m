From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: refactor
Date: Fri, 08 Jan 2021 15:09:01 +0000
Message-ID: <105877.c756804840@nixpkgs.nixlore.dev>
In-Reply-To: <105877@nixpkgs.nixlore.dev>
References: <105877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105877#issuecomment-756804840
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since I started using `fetchzip` everywhere, I lost the ability to fetch arbitrary sources without providing a hash, for unreleased versions. There are two ways I could fix this:
1. for unreleased versions, revert to `fetchTarball` in the default fetcher, which supports downloads without hashes,
2. make it necessary to provide a hash even for unreleased version, using e.g.
  ```nix
     mathcomp.override {version = "#682"; sha256 = "<the sha256>";}
  ```
  but this comes with extra burden for the casual users since there will be no more easy setups mentioning only a branch...

@vbgl and @Zimmi48 what do you think? Do you see other solutions?

EDIT: I opted for 1. in a quite compact way, we'll see what comes out of this...
