From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tintin: restore, 2.02.12 -> 2.02.20, adopt
Date: Sat, 16 Jul 2022 21:58:54 +0000
Message-ID: <180741.rc922725208@nixpkgs.nixlore.dev>
In-Reply-To: <180741.patch.3d55811e1cdd@nixpkgs.nixlore.dev>
References: <180741@nixpkgs.nixlore.dev> <180741.patch.3d55811e1cdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180741#discussion_r922725208
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/tintin/default.nix b/pkgs/games/tintin/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, fetchFromGitHub, lib, zlib, pcre
> +, memorymappingHook, memstreamHook
> +, tlsSupport ? true, gnutls ? null
> +# ^ set { tlsSupport = false; } to reduce closure size by ~= 18.6 MB
> +}:
> +
> +assert tlsSupport -> gnutls != null;
> +

```suggestion
, tlsSupport ? true, gnutls
# ^ set { tlsSupport = false; } to reduce closure size by ~= 18.6 MB
}:

```
