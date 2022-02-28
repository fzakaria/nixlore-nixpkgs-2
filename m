From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wg-quick: add autostart option to interfaces
Date: Mon, 28 Feb 2022 19:38:29 +0000
Message-ID: <162219.rc816194049@nixpkgs.nixlore.dev>
In-Reply-To: <162219.patch.40e130668aa9@nixpkgs.nixlore.dev>
References: <162219@nixpkgs.nixlore.dev> <162219.patch.40e130668aa9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162219#discussion_r816194049
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wg-quick.nix b/nixos/modules/services/networking/wg-quick.nix
> @@ -17,6 +17,13 @@ let
>          description = "The IP addresses of the interface.";
>        };
>  
> +      autostart = mkOption {
> +        description = "Start the systemd-unit automatically.";

```suggestion
        description = "Whether to bring up this interface automatically during boot.";
```
talking about the entire interface seems more clear here since the unit is a bit of an impementation detail.
