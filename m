From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] truvari: disable some tests on darwin
Date: Mon, 15 May 2023 00:59:57 +0000
Message-ID: <231598.rc1193242876@nixpkgs.nixlore.dev>
In-Reply-To: <231598.rc1193196553@nixpkgs.nixlore.dev>
References: <231598@nixpkgs.nixlore.dev> <231598.rc1193196553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231598#discussion_r1193242876
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/truvari/default.nix b/pkgs/applications/science/biology/truvari/default.nix
> @@ -24,6 +26,19 @@ in python3Packages.buildPythonApplication rec {
>      hash = "sha256-UJNMKEV5m2jFqnWvkVAtymkcE2TjPIXp7JqRZpMSqsE=";
>    };
>  
> +  patches = lib.optionals stdenv.isDarwin [

I thought to avoid Linux rebuilds, but I understand it is because of the source related issue.
