From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mediatomb: Improve service + add gerbera support and tests
Date: Sun, 19 Jul 2020 15:47:27 +0000
Message-ID: <93450.rc456923970@nixpkgs.nixlore.dev>
In-Reply-To: <93450.rc456918807@nixpkgs.nixlore.dev>
References: <93450@nixpkgs.nixlore.dev> <93450.rc456918807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93450#discussion_r456923970
X-GitHub-Login: ardumont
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

Thanks for the heads up, sounds reasonable an approach.

I'm still trying to wrap my head around the other parts of the equation:
- about dynamic/static uid/gid you referred to me...
- also migration, how one can run this without keeping too much `mediatomb` references all around?... etc... [1]

[1] All in all, it looks like simplest way forward is to keep mediatomb user/group even when running with the new gerbera package...
