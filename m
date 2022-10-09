From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/please: init module
Date: Sun, 09 Oct 2022 17:55:12 +0000
Message-ID: <192671.rc990819020@nixpkgs.nixlore.dev>
In-Reply-To: <192671.patch.159d64a73ab5@nixpkgs.nixlore.dev>
References: <192671@nixpkgs.nixlore.dev> <192671.patch.159d64a73ab5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192671#discussion_r990819020
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/please.nix b/nixos/modules/security/please.nix
> @@ -0,0 +1,106 @@
> [...]
> +      wheel_edit_as_root = wheel_run_as_root // { type = "edit"; };
> +      wheel_list_as_root = wheel_run_as_root // { type = "list"; };
> +    };
> +
> +    environment = {
> +      systemPackages = [ cfg.package ];
> +
> +      etc."please.ini".source = ini.generate "please.ini" cfg.settings;

Oh, we'll probably also want a rule that allows root to do anything using please. I don't know if please does this implicitly, but if not, it's something that should be added.

I'd argue it should go here, like `({ root_run = { needs_password = false; ... }; root_edit = { ... }; root_list = { ... }; } // cfg.settings)` so that users can't overwrite it (though the message when providing a same-named rule won't be that pretty) -- doas does something similar by just hardcoding `permit nopass keepenv root` in the generated file.
