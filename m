From: "virchau13" <virchau13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pipewire: 0.3.45 -> 0.3.48
Date: Mon, 21 Mar 2022 11:30:43 +0000
Message-ID: <160482.rc831005586@nixpkgs.nixlore.dev>
In-Reply-To: <160482.rc827182135@nixpkgs.nixlore.dev>
References: <160482@nixpkgs.nixlore.dev> <160482.rc827182135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160482#discussion_r831005586
X-GitHub-Login: virchau13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/daemon/pipewire-pulse.conf.json b/nixos/modules/services/desktops/pipewire/daemon/pipewire-pulse.conf.json
> @@ -37,6 +39,61 @@
> [...]
> -  "context.exec": [],
> -  "stream.properties": {}
> +  "context.exec": [
> +    {
> +      "path": "pactl",
> +      "args": "load-module module-always-sink"
> +    }
> +  ],

`pipewire-pulse` didn't work on my system until I added 
```
systemd.user.services.pipewire-pulse.path = [ pkgs.pulseaudio ];
```
to my configuration.

I sense a diff may be required :P
