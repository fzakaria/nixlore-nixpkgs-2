From: "andreisergiu98" <andreisergiu98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ombi: init at 4.0.1292
Date: Tue, 30 Mar 2021 09:31:48 +0000
Message-ID: <117946.rc603936359@nixpkgs.nixlore.dev>
In-Reply-To: <117946.rc603662839@nixpkgs.nixlore.dev>
References: <117946@nixpkgs.nixlore.dev> <117946.rc603662839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117946#discussion_r603936359
X-GitHub-Login: andreisergiu98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ombi.nix b/nixos/modules/services/misc/ombi.nix
> @@ -0,0 +1,76 @@
> [...]
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.tmpfiles.rules = [
> +      "d '${cfg.dataDir}' 0700 ${cfg.user} ${cfg.group} - -"
> +    ];
> +
> +    systemd.services.ombi = {

Well there is nothing stopping them from creating the file manually. I guess we could also create an option for that, but it would be a little more complicated. However you think it's best.
