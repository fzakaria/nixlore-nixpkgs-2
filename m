From: "cmoog" <cmoog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coder: fix broken pkg
Date: Mon, 18 Sep 2023 22:09:36 +0000
Message-ID: <255964.rc1329330517@nixpkgs.nixlore.dev>
In-Reply-To: <255964.rc1329323886@nixpkgs.nixlore.dev>
References: <255964@nixpkgs.nixlore.dev> <255964.rc1329323886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255964#discussion_r1329330517
X-GitHub-Login: cmoog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/coder/default.nix b/pkgs/development/tools/coder/default.nix
> @@ -15,7 +15,7 @@
>  
>  buildGoModule rec {
>    pname = "coder";
> -  version = "0.17.1";
> +  version = "2.1.5";

Nice catch. After bumping the source hashes it seems that the derivation will require additional rework to support the upstream switch from yarn to pnpm. For now, I think I'll just restrict this PR to fixing the brokenness with 0.17.x.
