From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireguard: allow customizing peer unit name
Date: Tue, 16 May 2023 08:26:46 +0000
Message-ID: <232019.rc1194802759@nixpkgs.nixlore.dev>
In-Reply-To: <232019.rc1194357607@nixpkgs.nixlore.dev>
References: <232019@nixpkgs.nixlore.dev> <232019.rc1194357607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232019#discussion_r1194802759
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -170,10 +170,22 @@ let
> [...]
> -  peerOpts = {
> +  peerOpts = self: {
>  
>      options = {
>  
> +      name = mkOption {
> +        default =
> +          replaceChars

Thanks. `replaceChars` was copypasted from 22.11, where this patch was developed against. Haven't seen that in master it's already `replaceStrings`.
