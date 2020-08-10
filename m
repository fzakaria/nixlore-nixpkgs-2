From: "tokudan" <tokudan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] borgbackup: Allow backup of data streams
Date: Mon, 10 Aug 2020 17:49:40 +0000
Message-ID: <94685.rc468075483@nixpkgs.nixlore.dev>
In-Reply-To: <94685.rc465978002@nixpkgs.nixlore.dev>
References: <94685@nixpkgs.nixlore.dev> <94685.rc465978002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94685#discussion_r468075483
X-GitHub-Login: tokudan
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

Should be solved in the update
