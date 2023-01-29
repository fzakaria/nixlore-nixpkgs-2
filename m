From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Octoprint vcgencmd patch
Date: Sun, 29 Jan 2023 07:09:20 +0000
Message-ID: <213201.rc1089881367@nixpkgs.nixlore.dev>
In-Reply-To: <213201.rc1089881281@nixpkgs.nixlore.dev>
References: <213201@nixpkgs.nixlore.dev> <213201.rc1089881281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213201#discussion_r1089881367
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

testing right now
