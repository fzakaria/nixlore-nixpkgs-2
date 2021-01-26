From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Tue, 26 Jan 2021 03:36:50 +0000
Message-ID: <109393.rc564196742@nixpkgs.nixlore.dev>
In-Reply-To: <109393.patch.c61c0cc04f46@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.patch.c61c0cc04f46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r564196742
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bee-clef.nix b/nixos/modules/services/networking/bee-clef.nix
> @@ -0,0 +1,76 @@
> [...]
> +  ### implementation
> +
> +  config = mkIf cfg.enable {
> +    systemd.packages = [ pkgs.bee-clef ];
> +    # if we ever want to have rules.js under /etc/bee-clef/
> +    # environment.etc."bee-clef/rules.js".source = ${pkgs.bee-clef}/rules.js
> +
> +    services.bee-clef = {

You should remove this. Both options already have default values provided.
