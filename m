From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Thu, 15 Apr 2021 00:24:05 +0000
Message-ID: <119110.rc613667034@nixpkgs.nixlore.dev>
In-Reply-To: <119110.patch.1bdb503184ba@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev> <119110.patch.1bdb503184ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#discussion_r613667034
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
> @@ -0,0 +1,431 @@
> [...]
> +      (lib.mkIf (cfg.extraSettings != { }) cfg.extraSettings )
> +    ];
> +
> +    systemd.tmpfiles.rules = [
> +      "d '/var/lib/peertube/config' 0700 ${cfg.user} ${cfg.group} - -"
> +      "z '/var/lib/peertube/config' 0700 ${cfg.user} ${cfg.group} - -"
> +      "d '/var/lib/peertube/storage' 0750 ${cfg.user} ${cfg.group} - -"
> +      "z '/var/lib/peertube/storage' 0750 ${cfg.user} ${cfg.group} - -"

I guess `StateDirectory` alone isn't sufficient?
