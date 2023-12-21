From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepfilter-ladspa,nixos/deepfilter,nixos/rnnoise: init
Date: Thu, 21 Dec 2023 12:05:03 +0000
Message-ID: <240048.c1866136354@nixpkgs.nixlore.dev>
In-Reply-To: <240048@nixpkgs.nixlore.dev>
References: <240048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240048#issuecomment-1866136354
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would prefer to have this outside the `services.pipewire` module, as these are not official Pipewire tools.

I think this is fine to have there? It's where the new options are most relevant. `services.pipewire` is for configuration of the PipeWire installation, and plugins are effectively a part of the installation. I don't think moving these options out of `services.pipewire` will make NixOS clearer or easier to configure. The option documentation should already make clear that a plugin is configured, and that's sufficient IMO.

It would make sense to separate out these options if they were useful outside of PipeWire.
