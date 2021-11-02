From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/proxmox-image: init
Date: Tue, 02 Nov 2021 13:52:30 +0000
Message-ID: <144013.rc741077061@nixpkgs.nixlore.dev>
In-Reply-To: <144013.patch.9c3ce249708e@nixpkgs.nixlore.dev>
References: <144013@nixpkgs.nixlore.dev> <144013.patch.9c3ce249708e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144013#discussion_r741077061
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/proxmox-image.nix b/nixos/modules/virtualisation/proxmox-image.nix
> @@ -0,0 +1,168 @@
> [...]
> +          default = "1";
> +          description = ''
> +            Expect guest to have qemu agent running
> +          '';
> +        };
> +      };
> +      qemuExtraConf = mkOption {
> +        type = types.attrsOf types.anything;

If it's not too complex, I'd try to make this well typed.
Like: `with types; attrsOf (oneOf [ str int ... ])`.
