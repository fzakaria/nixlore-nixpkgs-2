From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] olivetin: init at 2023.03.25
Date: Mon, 16 Oct 2023 18:18:12 +0000
Message-ID: <256045.rc1361104016@nixpkgs.nixlore.dev>
In-Reply-To: <256045.patch.50ecedaf8128@nixpkgs.nixlore.dev>
References: <256045@nixpkgs.nixlore.dev> <256045.patch.50ecedaf8128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256045#discussion_r1361104016
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/olivetin.nix b/nixos/modules/services/admin/olivetin.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +    systemd.tmpfiles.rules = [
> +      "d '${cfg.dataDir}' 0700 ${cfg.user} ${cfg.group} - -"
> +    ];
> +
> +    systemd.services.olivetin = {
> +      description = "OliveTin";

If you're gonna have a description at all, it should probably be something more descriptive
