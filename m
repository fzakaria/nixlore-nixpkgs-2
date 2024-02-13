From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] softether: update (including multiple security fix), multple module bug fixes, optional regional-lockout removing patch
Date: Tue, 13 Feb 2024 10:05:26 +0000
Message-ID: <248287.rc1487529781@nixpkgs.nixlore.dev>
In-Reply-To: <248287.patch.0fd20fff86bf@nixpkgs.nixlore.dev>
References: <248287@nixpkgs.nixlore.dev> <248287.patch.0fd20fff86bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248287#discussion_r1487529781
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/softether.nix b/nixos/modules/services/networking/softether.nix
> @@ -61,89 +61,60 @@ in
> [...]
> -                    install -m0600 ${package}${cfg.dataDir}/$d/hamcore.se2 ${cfg.dataDir}/$d/hamcore.se2
> -                fi
> -            done
> -            rm -rf ${cfg.dataDir}/vpncmd/vpncmd
> -            ln -s ${package}${cfg.dataDir}/vpncmd/vpncmd ${cfg.dataDir}/vpncmd/vpncmd
> -        '';
> -      };
> +      systemd.tmpfiles.rules = [

Maybe this would be a good idea to switch to the new tmpfiles syntax.
