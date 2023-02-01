From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/virtualbox-image: Make virtualbox OVA generation more generic
Date: Wed, 01 Feb 2023 08:47:47 +0000
Message-ID: <196840.rc1092919615@nixpkgs.nixlore.dev>
In-Reply-To: <196840.patch.b9dab4855bab@nixpkgs.nixlore.dev>
References: <196840@nixpkgs.nixlore.dev> <196840.patch.b9dab4855bab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196840#discussion_r1092919615
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/virtualbox-image.nix b/nixos/modules/virtualisation/virtualbox-image.nix
> @@ -107,6 +107,23 @@ in {
>            };
>          });
>        };
> +      postExportCommands = mkOption {
> +        type = types.lines;
> +        default = "";
> +        example = ''
> +          ${pkgs.cot}/bin/cot edit-hardware $fn \

`$fn` looks like a file path, can you add quotes?
