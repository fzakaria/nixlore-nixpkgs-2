From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireguard: allow customizing peer unit name
Date: Mon, 15 May 2023 20:58:58 +0000
Message-ID: <232019.rc1194357607@nixpkgs.nixlore.dev>
In-Reply-To: <232019.patch.50b845c5a64a@nixpkgs.nixlore.dev>
References: <232019@nixpkgs.nixlore.dev> <232019.patch.50b845c5a64a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232019#discussion_r1194357607
X-GitHub-Login: emilylange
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

I can't really comment on the change itself, but I know that `replaceChars` is deprecated.
Please use `replaceStrings` instead :)

https://github.com/NixOS/nixpkgs/blob/37878b459ddfbde32fafa1fabd2bd78f5b26e02c/lib/strings.nix#L486-L487


```suggestion
      name = mkOption {
        default =
          replaceStrings
```
