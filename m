From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mediatomb: Improve service + add gerbera support and tests
Date: Sun, 19 Jul 2020 14:58:36 +0000
Message-ID: <93450.rc456918807@nixpkgs.nixlore.dev>
In-Reply-To: <93450.patch.3248506a002a@nixpkgs.nixlore.dev>
References: <93450@nixpkgs.nixlore.dev> <93450.patch.3248506a002a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93450#discussion_r456918807
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mediatomb.nix b/nixos/modules/services/misc/mediatomb.nix
> @@ -256,31 +326,33 @@ in {
> [...]
>        wantedBy = [ "multi-user.target" ];
> -      path = [ pkgs.mediatomb ];
> -      serviceConfig.ExecStart = "${pkgs.mediatomb}/bin/mediatomb -p ${toString cfg.port} ${if cfg.interface!="" then "-e ${cfg.interface}" else ""} ${if cfg.customCfg then "" else "-c ${mtConf}"} -m ${cfg.dataDir}";
> +      serviceConfig.ExecStart = "${binaryCommand} --port ${toString cfg.port} ${interfaceFlag} ${configFlag} --home ${cfg.dataDir}";
>        serviceConfig.User = "${cfg.user}";
>      };
>  
> -    users.groups = optionalAttrs (cfg.group == "mediatomb") {

This is a well defined pattern in modules and adds a nice escape hatch for users to customize things. What about the scenario where a user has a single dedicated account to manage a music sharing application and `mediatomb` would also run as this user? Or any other scenario you or I can't think of but some user who needs customization can? Please don't remove this, going against a well defined pattern, unless you have very good reason to do so.
