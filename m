From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Octoprint vcgencmd patch
Date: Sun, 29 Jan 2023 08:09:03 +0000
Message-ID: <213201.rc1089893874@nixpkgs.nixlore.dev>
In-Reply-To: <213201.rc1089881281@nixpkgs.nixlore.dev>
References: <213201@nixpkgs.nixlore.dev> <213201.rc1089881281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213201#discussion_r1089893874
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/octoprint.nix b/nixos/modules/services/misc/octoprint.nix
> @@ -106,6 +106,8 @@ in
>  
>      systemd.tmpfiles.rules = [
>        "d '${cfg.stateDir}' - ${cfg.user} ${cfg.group} - -"
> +      # this will allow octoprint read access to raspberry specific hardware to check for throttling
> +      "a /dev/vchiq - - - - u:octoprint:r"

My testing showed:

- No errors on x86-linux systems (tested in a VM) where no `dev/vchiq` exists. `systemctl status systemd-tmpfiles-setup.service` does not show any errors, just like `journalctl -xeu systemd-tmpfiles-setup.service`
- No errors show on raspberry pi 4 (just like above)
- correct permissions are added as confirmed by `getfacl /dev/vchiq` 
- `octoprint` can use `vcgencmd` and confirmed per CLI with `sudo -u octoprint vcgencmd get_throttled`
- `octoprint` WebUI doesn't show `vcgencmd` error anymore and seems to detect correct sate (as seen in startup logs)
