From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/image: systemd-repart based GPT image builder
Date: Mon, 24 Jul 2023 22:28:24 +0000
Message-ID: <245250.rc1272821467@nixpkgs.nixlore.dev>
In-Reply-To: <245250@nixpkgs.nixlore.dev>
References: <245250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245250#discussion_r1272821467
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/gpt.nix b/nixos/modules/image/gpt.nix
> @@ -0,0 +1,199 @@
> [...]
> +    options = {
> +      storePaths = lib.mkOption {
> +        type = with lib.types; listOf path;
> +        default = [ ];
> +        description = lib.mdDoc "The store paths to inlcude in the partition.";
> +      };
> +
> +      stripStorePaths = lib.mkOption {

```suggestion
      stripNixStorePrefix = lib.mkOption {
```

The name is very unclear IMHO.
