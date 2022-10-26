From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] isabelle: 2021-1 -> 2022
Date: Wed, 26 Oct 2022 19:47:28 +0000
Message-ID: <191966.rc1006121339@nixpkgs.nixlore.dev>
In-Reply-To: <191966.patch.f6b110fb50d8@nixpkgs.nixlore.dev>
References: <191966@nixpkgs.nixlore.dev> <191966.patch.f6b110fb50d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191966#discussion_r1006121339
X-GitHub-Login: SuperSandro2000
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

This should just be the default without null checks.
