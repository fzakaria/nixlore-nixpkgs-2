From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: apply RFC0042 and harden the service
Date: Mon, 27 Jul 2020 04:12:34 +0000
Message-ID: <92106.rc460637325@nixpkgs.nixlore.dev>
In-Reply-To: <92106.rc460500714@nixpkgs.nixlore.dev>
References: <92106@nixpkgs.nixlore.dev> <92106.rc460500714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92106#discussion_r460637325
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -1,52 +1,56 @@
> [...]
> -        description = ''
> -          Whether or not to enable the headless Transmission BitTorrent daemon.
> +      enable = mkEnableOption ''the headless Transmission BitTorrent daemon.
>  
> -          Transmission daemon can be controlled via the RPC interface using
> -          transmission-remote or the WebUI (http://localhost:9091/ by default).
> +        Transmission daemon can be controlled via the RPC interface using
> +        transmission-remote, the WebUI (http://${cfg.settings.rpc-bind-address}:${toString cfg.settings.rpc-port}/ by default),

Oh, nice catch. Indeed I was mislead because before values were used, but they were constant values. Thanks!
