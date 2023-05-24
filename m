From: "leoluk" <leoluk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] memreserver: init and add module
Date: Wed, 24 May 2023 19:16:51 +0000
Message-ID: <225819.rc1204655661@nixpkgs.nixlore.dev>
In-Reply-To: <225819.patch.ad6fc129406c@nixpkgs.nixlore.dev>
References: <225819@nixpkgs.nixlore.dev> <225819.patch.ad6fc129406c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225819#discussion_r1204655661
X-GitHub-Login: leoluk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/memreserver.nix b/nixos/modules/hardware/memreserver.nix
> @@ -0,0 +1,30 @@
> [...]
> +          Enable memreserver sleep hook.
> +          Makes sure that GPUs with dedicated VRAM can suspend correctly.
> +        '';
> +      };
> +    };
> +  };
> +
> +  config = mkIf hardware.memreserver.enable {

```suggestion
  config = mkIf config.hardware.memreserver.enable {
```
