From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/consul: add types
Date: Wed, 27 Jan 2021 19:35:55 +0000
Message-ID: <110880.rc565580844@nixpkgs.nixlore.dev>
In-Reply-To: <110880.patch.b0d9ce74cd4f@nixpkgs.nixlore.dev>
References: <110880@nixpkgs.nixlore.dev> <110880.patch.b0d9ce74cd4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110880#discussion_r565580844
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/consul.nix b/nixos/modules/services/networking/consul.nix
> @@ -99,6 +99,7 @@ in
>  
>        extraConfig = mkOption {
>          default = { };
> +        type = types.lines;

I don't think this is the right type.

```suggestion
        type = types.attrsOf types.str;
```
