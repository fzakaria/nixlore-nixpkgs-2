From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] public-inbox: 1.8.0 -> 1.9.0
Date: Sun, 04 Jun 2023 09:21:17 +0000
Message-ID: <207879.rc1216447155@nixpkgs.nixlore.dev>
In-Reply-To: <207879.patch.cb935ee1b3b5@nixpkgs.nixlore.dev>
References: <207879@nixpkgs.nixlore.dev> <207879.patch.cb935ee1b3b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207879#discussion_r1216447155
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/public-inbox/default.nix b/pkgs/servers/mail/public-inbox/default.nix
> @@ -141,7 +163,7 @@ buildPerlPackage rec {
>            git
>            /* for InlineC */
>            gnumake
> -          stdenv.cc.cc
> +          stdenv.cc

This doesn't seem to have been enough to fix InlineC — it now complains about crypt.h missing, so presumably we need libxcrypt exposed as well.
