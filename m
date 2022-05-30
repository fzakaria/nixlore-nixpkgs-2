From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Add example of using NixOS' etc
Date: Mon, 30 May 2022 12:37:34 +0000
Message-ID: <175474.rc884787128@nixpkgs.nixlore.dev>
In-Reply-To: <175474.patch.44522c1d5996@nixpkgs.nixlore.dev>
References: <175474@nixpkgs.nixlore.dev> <175474.patch.44522c1d5996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175474#discussion_r884787128
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/examples.nix b/pkgs/build-support/docker/examples.nix
> @@ -582,6 +592,37 @@ rec {
> [...]
> +      }));
> +    in pkgs.dockerTools.streamLayeredImage {
> +      name = "etc";
> +      tag = "latest";
> +      enableFakechroot = true;
> +      fakeRootCommands = ''
> +        mkdir -p /etc
> +        ${nixosCore.config.system.build.etcActivationCommands}

We should have a function in `dockerTools` that just takes a module and runs the whole activation script, but I don't think the modules are in a state to support that yet. Until then, this is the best we can do.
