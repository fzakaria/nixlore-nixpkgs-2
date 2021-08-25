From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-analyzer: enable check by default
Date: Wed, 25 Aug 2021 13:29:36 +0000
Message-ID: <135610.rc695752961@nixpkgs.nixlore.dev>
In-Reply-To: <135610.patch.4b8c79896c80@nixpkgs.nixlore.dev>
References: <135610@nixpkgs.nixlore.dev> <135610.patch.4b8c79896c80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135610#discussion_r695752961
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/rust-analyzer/default.nix b/pkgs/development/tools/rust/rust-analyzer/default.nix
> @@ -17,9 +16,14 @@ rustPlatform.buildRustPackage rec {
>      sha256 = "sha256-6Tbgy77Essi3Hyd5kdJ7JJbx7RuFZQWURfRrpScvPPQ=";
>    };
>  
> +  patches = [

I would perhaps include a comment saying why we want to ignore those tests.
A simple "We do not care about code formatting and git tests in building a package".
It sounds obvious, however I think it makes understanding easier.
If you feel strongly against this. Feel free to ignore.
