From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepfilter-ladspa,nixos/deepfilter,nixos/rnnoise: init
Date: Tue, 27 Jun 2023 13:53:14 +0000
Message-ID: <240048.rc1243788260@nixpkgs.nixlore.dev>
In-Reply-To: <240048.patch.7eca7d794663@nixpkgs.nixlore.dev>
References: <240048@nixpkgs.nixlore.dev> <240048.patch.7eca7d794663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240048#discussion_r1243788260
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/filter.nix b/nixos/modules/services/desktops/pipewire/filter.nix
> @@ -0,0 +1,165 @@
> [...]
> +          control = {
> +            "Attenuation Limit (dB)" = pwcfg.deepfilter.attenuationLimit;
> +          };
> +        } ];
> +        "audio.rate" = 48000;
> +        "audio.position" = ["FL"];
> +        "capture.props" = {
> +          "node.passive" = true;

Does wireplumber autoconnect this nowadays or does it require manually connecting in every session? In the latter case it would be nice to expose an option to set `"node.name"` to make the filter always connect to a specific source. Then the filter can be set as the default source e.g. in pavucontrol and everything will use it by default. Ditto for rnnoise below.
