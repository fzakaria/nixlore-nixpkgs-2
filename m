From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] borgbackup: Allow backup of data streams
Date: Wed, 05 Aug 2020 20:15:37 +0000
Message-ID: <94685.rc465978002@nixpkgs.nixlore.dev>
In-Reply-To: <94685.patch.617717839282@nixpkgs.nixlore.dev>
References: <94685@nixpkgs.nixlore.dev> <94685.patch.617717839282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94685#discussion_r465978002
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -41,14 +41,26 @@ let
> [...]
> -      --compression ${cfg.compression} \
> -      --exclude-from ${mkExcludeFile cfg} \
> -      $extraCreateArgs \
> -      "::$archiveName$archiveSuffix" \
> -      ${escapeShellArgs cfg.paths}
> -  '' + optionalString cfg.appendFailedSuffix ''
> +  '' + (
> +    if (cfg.paths == [ "-" ]) then

You can avoid code duplication in the then.. and else.. branch by using something like
```
${if (cfg.Paths == ["-"]) then  (cfg.backupCommand + " | ") else "" }  borg create extraArgs \
```
