From: "virchau13" <virchau13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pipewire: 0.3.45 -> 0.3.48
Date: Thu, 24 Mar 2022 02:25:53 +0000
Message-ID: <160482.rc833863602@nixpkgs.nixlore.dev>
In-Reply-To: <160482.rc827182135@nixpkgs.nixlore.dev>
References: <160482@nixpkgs.nixlore.dev> <160482.rc827182135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160482#discussion_r833863602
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

Yeah, sorry, the error turned out to be a different issue caused by stale symlinks.
