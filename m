From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galene: init at 0.2
Date: Fri, 22 Jan 2021 02:19:13 +0000
Message-ID: <109414.rc562332665@nixpkgs.nixlore.dev>
In-Reply-To: <109414.patch.cea5fca27514@nixpkgs.nixlore.dev>
References: <109414@nixpkgs.nixlore.dev> <109414.patch.cea5fca27514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109414#discussion_r562332665
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/galene.nix b/nixos/modules/services/web-apps/galene.nix
> @@ -0,0 +1,187 @@
> [...]
> +        C '${cfg.dataRootPath}/cert.pem' 0700 ${cfg.user} ${cfg.group} - ${cfg.certFile}
> +      ''
> +      ++ optional (cfg.recordingsRootPath == defaultRecordingsRootPath)
> +      "d '${cfg.recordingsRootPath}' 0770 ${cfg.user} ${cfg.group}"
> +      ++ optional (cfg.dataRootPath == defaultDataRootPath)
> +      "d '${cfg.dataRootPath}' 0770 ${cfg.user} ${cfg.group}"
> +      ++ optional (cfg.groupsRootPath == defaultGroupsRootPath)
> +      "d '${cfg.groupsRootPath}' 0770 ${cfg.user} ${cfg.group}";

Would something like this be better?
```
systemd.services.galene.serviceConfig = mkMerge [
  (mkIf (cfg.stateDir == "/var/lib/galene") { StateDirectory = [ "galene" ]; })
  (mkIf (cfg.dataRootPath == "/var/lib/galene/data") { StateDirectory = [ "galene" "galene/data" ]; })
  (mkIf (cfg.groupsRootPath == "/var/lib/galene/groups") { StateDirectory = [ "galene" "galene/groups" ]; })
  (mkIf (cfg.recordingsRootPath == "/var/lib/galene/recordings") { StateDirectory = [ "galene" "galene/recordings" ]; })
];
```
