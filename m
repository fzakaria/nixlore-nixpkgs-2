From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/lxc-container: split logic into a profile and installation image module
Date: Mon, 14 Mar 2022 16:28:43 +0000
Message-ID: <164129.rc826149141@nixpkgs.nixlore.dev>
In-Reply-To: <164129.patch.fe8394eecdf3@nixpkgs.nixlore.dev>
References: <164129@nixpkgs.nixlore.dev> <164129.patch.fe8394eecdf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164129#discussion_r826149141
X-GitHub-Login: mkg20001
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

this (until bottom) should either go to the profile or (maybe better) into the hydra image only
