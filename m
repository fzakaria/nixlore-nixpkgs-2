From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC/WiP] Init keylime and its services
Date: Sun, 22 Oct 2023 21:26:06 +0000
Message-ID: <255540.rc1367972037@nixpkgs.nixlore.dev>
In-Reply-To: <255540.patch.8e95db81aed5@nixpkgs.nixlore.dev>
References: <255540@nixpkgs.nixlore.dev> <255540.patch.8e95db81aed5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255540#discussion_r1367972037
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/keylime-agent.nix b/nixos/modules/services/security/keylime-agent.nix
> @@ -0,0 +1,83 @@
> [...]
> +    environment.etc."keylime/agent.conf".source = "${pkgs.rust-keylime}/etc/keylime/agent.conf";
> +
> +    systemd.tmpfiles.rules = [
> +      "d ${cfg.stateDir} 0770 ${cfg.user} ${cfg.group} - -"
> +      "d ${cfg.stateDir}/cv_ca 0770 ${cfg.user} ${cfg.group} - -"
> +    ];
> +
> +    systemd.services.keylime-agent = {

The package seems to vendor these files. Maybe we should use the upstream files, instead of maintaining our own copy?
