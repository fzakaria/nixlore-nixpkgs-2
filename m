From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/monado: init
Date: Mon, 18 Dec 2023 19:42:47 +0000
Message-ID: <245005.rc1430577349@nixpkgs.nixlore.dev>
In-Reply-To: <245005.patch.3f7e9baeebab@nixpkgs.nixlore.dev>
References: <245005@nixpkgs.nixlore.dev> <245005.patch.3f7e9baeebab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245005#discussion_r1430577349
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/monado.nix b/nixos/modules/services/hardware/monado.nix
> @@ -0,0 +1,86 @@
> [...]
> +    };
> +
> +    environment.systemPackages = [ cfg.package ];
> +    environment.pathsToLink = [ "/share/openxr" ];
> +
> +    environment.etc."xdg/openxr/1/active_runtime.json" = mkIf cfg.defaultRuntime {
> +      source = "${cfg.package}/share/openxr/1/openxr_monado.json";
> +    };

This does not appear to work. I had set SteamVR as the default via SteamVR's setting and upon enabling this, it'd still try to run SteamVR. Might be a home-overrides-system config thing though.
