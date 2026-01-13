From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Tue, 13 Jan 2026 13:01:18 +0000
Message-ID: <216245.rc2686321587@nixpkgs.nixlore.dev>
In-Reply-To: <216245.patch.7a3e9ef2a175@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.patch.7a3e9ef2a175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r2686321587
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/howdy/package.nix b/pkgs/by-name/ho/howdy/package.nix
> @@ -0,0 +1,159 @@
> [...]
> +    # Don't install the config file. We handle it in the module.
> +    ./dont-install-config.patch
> +
> +    # Fix python path for howdy-gtk
> +    ./fix-gtk-py-path.patch
> +
> +    # Use os.execve instead of elevate package to preserve environment
> +    ./elevate.patch

These (Nix) comments are not enough. You should justify well why are these patches not sent upstream, meaning why do we vendor them. These (Nix) comments should explain why upstream will refuse to accept them - in case e.g the patches are too Nix specific. The 1st patch comment slightly explains this, but as I said in a different thread, I'm pretty sure the patch can be avoided altogether. As for 2nd patch, I still don't understand it's purpose. The 3rd patch is new right? As said generally, you should explain why is it not applicable to send it upstream.
