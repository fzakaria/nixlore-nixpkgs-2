From: "hugosenari" <hugosenari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: init at 284
Date: Tue, 24 Jan 2023 03:56:15 +0000
Message-ID: <209192.rc1084794685@nixpkgs.nixlore.dev>
In-Reply-To: <209192.patch.c0d9f21f50a9@nixpkgs.nixlore.dev>
References: <209192@nixpkgs.nixlore.dev> <209192.patch.c0d9f21f50a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209192#discussion_r1084794685
X-GitHub-Login: hugosenari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/cockpit.nix b/nixos/modules/services/monitoring/cockpit.nix
> @@ -0,0 +1,231 @@
> [...]
> +
> +    # allow cockpit to find it's plugins
> +    environment.pathsToLink = [ "/share/cockpit" ];
> +
> +    # generate cockpit settings
> +    environment.etc."cockpit/cockpit.conf".source = settingsFormat.generate "cockpit.conf" cfg.settings;
> +
> +    security.pam.services.cockpit = {};

**❔ question:** dumb question, why this is required?
