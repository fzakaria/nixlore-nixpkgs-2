From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/lxc-container: split logic into a profile and installation image module
Date: Tue, 12 Jul 2022 17:04:51 +0000
Message-ID: <164129.rc919210649@nixpkgs.nixlore.dev>
In-Reply-To: <164129.rc826149141@nixpkgs.nixlore.dev>
References: <164129@nixpkgs.nixlore.dev> <164129.rc826149141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164129#discussion_r919210649
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/lxc-image.nix b/nixos/modules/virtualisation/lxc-image.nix
> @@ -0,0 +1,128 @@
> [...]
> +            templates = templates.properties;
> +          };
> +          target = "/metadata.yaml";
> +        }
> +      ] ++ templates.files;
> +    };
> +
> +    # Allow the user to login as root without password.

I relooked at this and agree now, that passwordless login shouldn't be part of the image generation logic. I moved it into its own module `nixos/modules/virtualisation/lxc-passwordless-login.nix` and included it in the hydra image.
