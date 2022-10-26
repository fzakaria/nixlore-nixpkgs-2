From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] isabelle: 2021-1 -> 2022
Date: Wed, 26 Oct 2022 19:55:08 +0000
Message-ID: <191966.rc1006128177@nixpkgs.nixlore.dev>
In-Reply-To: <191966.rc1006121339@nixpkgs.nixlore.dev>
References: <191966@nixpkgs.nixlore.dev> <191966.rc1006121339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191966#discussion_r1006128177
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/isabelle/default.nix b/pkgs/applications/science/logic/isabelle/default.nix
> @@ -27,9 +27,15 @@ let
> [...]
>      '';
>    };
> +  hgSrc = if srcRev != null then
> +    fetchhg {
> +      url = srcUrl;
> +      rev = srcRev;
> +      sha256 = srcSha256;
> +    } else null;

But we don't want to fetch anything by default, HOL is distributed with the release. That is just to allow the user to specify a development version of HOL for their installation
