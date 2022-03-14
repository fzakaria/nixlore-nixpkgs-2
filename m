From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/lxc-container: split logic into a profile and installation image module
Date: Mon, 14 Mar 2022 18:27:08 +0000
Message-ID: <164129.rc826259134@nixpkgs.nixlore.dev>
In-Reply-To: <164129.rc826149141@nixpkgs.nixlore.dev>
References: <164129@nixpkgs.nixlore.dev> <164129.rc826149141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164129#discussion_r826259134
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

Actually this one https://github.com/NixOS/nixpkgs/blob/master/nixos/release.nix#L255-L284
