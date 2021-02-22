From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/noisetorch: init
Date: Mon, 22 Feb 2021 17:20:27 +0000
Message-ID: <114015.rc580433989@nixpkgs.nixlore.dev>
In-Reply-To: <114015.patch.a850d14bc255@nixpkgs.nixlore.dev>
References: <114015@nixpkgs.nixlore.dev> <114015.patch.a850d14bc255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114015#discussion_r580433989
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/noisetorch.nix b/nixos/modules/programs/noisetorch.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  config = mkIf cfg.enable {
> +    security.wrappers.noisetorch = {
> +      source = "${cfg.package}/bin/noisetorch";
> +      capabilities = "cap_sys_resource=+ep";
> +    };
> +  };

This doesn't adds the desktop files necessary for it to show in menu (`noisetorch`  is a GUI application), so it can only be started by terminal. It would be interesting to have a way to add this without using `environment.systemPackages` (since this would also add the non wrapped command to the PATH and cause conflicts).
