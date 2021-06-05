From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Sat, 05 Jun 2021 15:23:43 +0000
Message-ID: <113244.rc646003050@nixpkgs.nixlore.dev>
In-Reply-To: <113244.rc646000926@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.rc646000926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r646003050
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/builds.nix b/nixos/modules/services/misc/sourcehut/builds.nix
> @@ -0,0 +1,220 @@
> [...]
> +      "builds.sr.ht::worker".name = mkDefault "127.0.0.1:5020";
> +      "builds.sr.ht::worker".buildlogs = mkDefault "${scfg.statePath}/logs";
> +      "builds.sr.ht::worker".images = mkDefault "${image_dir}/images";
> +      "builds.sr.ht::worker".controlcmd = mkDefault "${image_dir}/images/control";
> +      "builds.sr.ht::worker".timeout = mkDefault "3m";
> +    };
> +
> +    services.nginx.virtualHosts."logs.sr.ht" =

Fixed (though I think it only matters if you want to directly expose it).
