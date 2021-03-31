From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ombi: init at 4.0.1292
Date: Wed, 31 Mar 2021 02:29:39 +0000
Message-ID: <117946.rc604551752@nixpkgs.nixlore.dev>
In-Reply-To: <117946.rc603662839@nixpkgs.nixlore.dev>
References: <117946@nixpkgs.nixlore.dev> <117946.rc603662839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117946#discussion_r604551752
X-GitHub-Login: aanderse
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

If the user can place the file in the state directory that sounds good enough. Someone could always add later if needed.
