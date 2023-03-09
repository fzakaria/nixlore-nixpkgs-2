From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Thu, 09 Mar 2023 08:19:40 +0000
Message-ID: <209870.rc1130632243@nixpkgs.nixlore.dev>
In-Reply-To: <209870.r1332179435@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.r1332179435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1130632243
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/meta.nix b/nixos/lib/testing/meta.nix
> @@ -22,7 +22,7 @@ in
>            };
>            timeout = lib.mkOption {
>              type = types.nullOr types.int;
> -            default = 3600;  # 1 hour
> +            default = null; # NOTE: null values are filtered out by `meta`.

Looks unrelated. Worth submitting separately?
