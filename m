From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: 19.0.4 -> 19.0.6, 20.0.1 -> 20.0.3, mark v19 as insecure
Date: Fri, 11 Dec 2020 09:48:19 +0000
Message-ID: <106598.rc540821142@nixpkgs.nixlore.dev>
In-Reply-To: <106598.patch.520b10453f65@nixpkgs.nixlore.dev>
References: <106598@nixpkgs.nixlore.dev> <106598.patch.520b10453f65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106598#discussion_r540821142
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
> @@ -1,7 +1,10 @@
>  { stdenv, fetchurl, nixosTests }:
>  
>  let
> -  generic = { version, sha256, insecure ? false }: stdenv.mkDerivation rec {
> +  generic = {
> +    version, sha256,
> +    insecure ? false, extraVulnerabilities ? []

Shouldn't we maybe rename `insecure` to `eol`? Since the meaning of this flag has been shifted with this PR
