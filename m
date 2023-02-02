From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] multipass: init at 1.11.0
Date: Thu, 02 Feb 2023 21:39:57 +0000
Message-ID: <214193.rc1095111691@nixpkgs.nixlore.dev>
In-Reply-To: <214193.patch.63e3f8da0977@nixpkgs.nixlore.dev>
References: <214193@nixpkgs.nixlore.dev> <214193.patch.63e3f8da0977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214193#discussion_r1095111691
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/multipass.nix b/nixos/modules/virtualisation/multipass.nix
> @@ -0,0 +1,76 @@
> [...]
> +          This option enables multipass, a daemon that manages
> +          virtualised Ubuntu instances with a simple command
> +          line interface.
> +        '';
> +      };
> +
> +      logLevel = mkOption {
> +        type = types.str;

```suggestion
        type = types.enum [ "error" "warning" "info" "debug" "trace" ];
```
better to have this as a type than unchecked free text relying on folks to never mistype anything.
