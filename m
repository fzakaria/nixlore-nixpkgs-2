From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pipewire: 0.3.45 -> 0.3.48
Date: Tue, 15 Mar 2022 16:41:28 +0000
Message-ID: <160482.rc827192738@nixpkgs.nixlore.dev>
In-Reply-To: <160482.rc827182135@nixpkgs.nixlore.dev>
References: <160482@nixpkgs.nixlore.dev> <160482.rc827182135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160482#discussion_r827192738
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

Removing the file is out of the question and maintaining a diff just for this seems like an unnecessary maintenance burden.

However I think it would make sense to pull in a basic set of pulseaudio utils when pulseaudio support is enabled. I'm thinking pactl, paplay and whatever tools are pulled into pulseaudio installs by default. Not sure how easy/hard that would be to do though, i.e. how entangled those are in the pulseaudio package.
