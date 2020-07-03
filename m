From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: apply RFC0042 and harden the service
Date: Fri, 03 Jul 2020 08:23:36 +0000
Message-ID: <92106.rc449448240@nixpkgs.nixlore.dev>
In-Reply-To: <92106.patch.2a49db6a89ef@nixpkgs.nixlore.dev>
References: <92106@nixpkgs.nixlore.dev> <92106.patch.2a49db6a89ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92106#discussion_r449448240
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

As much as like this PR and I think that the previous version of this module was awful, the permissions part is the one that has bothered me the most since always.

Thankfully, the permissions now are a little bit more configurable, but e.g you are hardcoding the permissions for the `settingsDir` and the `home` directory. It's most unfortunate that `tmpfiles.d` is not a setting a user can override via `mkForce`, in case they'd like to change these permissions. Anyway, perhaps the permissions for these directories as well should be configurable?

I once [talked on discourse](https://discourse.nixos.org/t/nixpkgs-policy-as-for-systemd-prestart-setup-scripts-vs-systemd-tmpfiles/5839) about how `systemd.tmpfiles` is bad because it's an array and not an attrset. I intend to open an RFC specifically for tmpfiles at the near future.
