From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracker: enable strictDeps
Date: Sat, 04 Mar 2023 10:18:14 +0000
Message-ID: <219418.rc1125433867@nixpkgs.nixlore.dev>
In-Reply-To: <219418.patch.92b9dce61b89@nixpkgs.nixlore.dev>
References: <219418@nixpkgs.nixlore.dev> <219418.patch.92b9dce61b89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219418#discussion_r1125433867
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tracker/default.nix b/pkgs/development/libraries/tracker/default.nix
> @@ -46,7 +46,9 @@ stdenv.mkDerivation rec {
>      pkg-config
>    ];
>  
> +  strictDeps = true;

Not sure what is the proper place but probably before first/after last dependency list, rather than in the middle. We currently [do not have it mapped](https://github.com/jtojnar/nixpkgs-hammering/blob/main/explanations/attribute-ordering.md).
