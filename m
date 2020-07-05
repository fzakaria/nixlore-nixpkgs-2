From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: apply RFC0042 and harden the service
Date: Sun, 05 Jul 2020 18:48:13 +0000
Message-ID: <92106.rc449907136@nixpkgs.nixlore.dev>
In-Reply-To: <92106.rc449448240@nixpkgs.nixlore.dev>
References: <92106@nixpkgs.nixlore.dev> <92106.rc449448240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92106#discussion_r449907136
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -104,47 +99,79 @@ in
> [...]
> -      "d '${fullSettings.incomplete-dir}' '${downloadDirPermissions}' '${cfg.user}' '${cfg.group}' - -"
> +    systemd.tmpfiles.rules =
> +      optionals (! hasPrefix "/var/lib/" cfg.home) [
> +        "d '${cfg.home}' 755 '${cfg.user}' '${cfg.group}' - -"
> +        # Avoid "Unsafe path transition" by specifying parent directory .config
> +        "d '${cfg.home}/.config' 755 '${cfg.user}' '${cfg.group}' - -"
> +        "d '${cfg.home}/${settingsDir}' 700 '${cfg.user}' '${cfg.group}' - -"
> +      ] ++

That's also resolved.
