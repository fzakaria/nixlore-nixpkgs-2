From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/chrony: disable PrivateDevices setting
Date: Thu, 19 Jan 2023 16:39:29 +0000
Message-ID: <210959.rc1081536093@nixpkgs.nixlore.dev>
In-Reply-To: <210959.rc1081457197@nixpkgs.nixlore.dev>
References: <210959@nixpkgs.nixlore.dev> <210959.rc1081457197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210959#discussion_r1081536093
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ntp/chrony.nix b/nixos/modules/services/networking/ntp/chrony.nix
> @@ -203,7 +203,7 @@ in
>            PrivateMounts = true;
>            # System Call Filtering
>            SystemCallArchitectures = "native";
> -          SystemCallFilter = [ "~@cpu-emulation @debug @keyring @mount @obsolete @privileged @resources" "@clock" "@setuid" "capset" "chown" ];
> +          SystemCallFilter = [ "~@cpu-emulation @debug @keyring @mount @obsolete @privileged @resources" "@clock" "@setuid" "capset" "chown" ] ++ lib.optional pkgs.stdenv.hostPlatform.isAarch64 "fchownat";

Everything that could be grouped together was done in the previous PR.
