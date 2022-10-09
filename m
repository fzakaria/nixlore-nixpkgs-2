From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/please: init module
Date: Sun, 09 Oct 2022 20:10:15 +0000
Message-ID: <192671.rc990833709@nixpkgs.nixlore.dev>
In-Reply-To: <192671.rc990819020@nixpkgs.nixlore.dev>
References: <192671@nixpkgs.nixlore.dev> <192671.rc990819020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192671#discussion_r990833709
X-GitHub-Login: azahi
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

Now `root` can do anything by default. I couldn't make `lib.mkForce` or something similar to work for the INI generator, so I just appended this configuration to the exposed option via `//`: this will ignore attributes with the same name on generation and won't error out (which I don't think is ideal, but I can't find other solutions to this).
