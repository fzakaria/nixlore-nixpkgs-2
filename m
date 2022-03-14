From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/lxc-container: split logic into a profile and installation image module
Date: Mon, 14 Mar 2022 16:44:39 +0000
Message-ID: <164129.rc826165215@nixpkgs.nixlore.dev>
In-Reply-To: <164129.rc826149141@nixpkgs.nixlore.dev>
References: <164129@nixpkgs.nixlore.dev> <164129.rc826149141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164129#discussion_r826165215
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

Hydra image only would mean putting the config here, right? https://github.com/NixOS/nixpkgs/blob/master/nixos/release.nix#L314

Personally I'd say these are good settings to have for an installation image. Also chances are high that people will look into the file when building an install image, at least compared to using the profile. It only does things that are also set in profiles/installation-device.nix, even though that does a lot more not very suited for containers I guess.
