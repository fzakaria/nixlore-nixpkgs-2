From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pipewire: 0.3.45 -> 0.3.48
Date: Wed, 23 Mar 2022 14:03:55 +0000
Message-ID: <160482.rc833307665@nixpkgs.nixlore.dev>
In-Reply-To: <160482.rc827182135@nixpkgs.nixlore.dev>
References: <160482@nixpkgs.nixlore.dev> <160482.rc827182135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160482#discussion_r833307665
X-GitHub-Login: jansol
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

Pipewire-pulse is working just fine on my machine. It prints the above mentioned error on startup but works as usual after that.
