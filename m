From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/noisetorch: init
Date: Thu, 20 May 2021 21:15:08 +0000
Message-ID: <114015.rc636475066@nixpkgs.nixlore.dev>
In-Reply-To: <114015.patch.a850d14bc255@nixpkgs.nixlore.dev>
References: <114015@nixpkgs.nixlore.dev> <114015.patch.a850d14bc255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114015#discussion_r636475066
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/noisetorch.nix b/nixos/modules/programs/noisetorch.nix
> @@ -0,0 +1,25 @@
> [...]
> +      '';
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    security.wrappers.noisetorch = {
> +      source = "${cfg.package}/bin/noisetorch";
> +      capabilities = "cap_sys_resource=+ep";

seems to be intended by upstream https://github.com/lawl/NoiseTorch#download--install
