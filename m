From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] litemdview: init at 0.0.32
Date: Mon, 09 Jan 2023 06:05:45 +0000
Message-ID: <209770.rc1064304807@nixpkgs.nixlore.dev>
In-Reply-To: <209770.patch.a6cb255f9194@nixpkgs.nixlore.dev>
References: <209770@nixpkgs.nixlore.dev> <209770.patch.a6cb255f9194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209770#discussion_r1064304807
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/litemdview/default.nix b/pkgs/applications/graphics/litemdview/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [
> +    autoconf
> +    automake
> +    pkg-config
> +    libtool
> +    cairo

I don't know `libtool` and `cairo` well enough, though are you sure that these are `nativeBuildInputs`?

Which roughly means, they provide binaries that are required to run during compilation, rather than libraries that need to be linked and available during runtime?

This distinction is mostly useful for cross compiling, still should be done correctly.

If you can explain why they should be `nativeBuildInputs` I'm fine with that…

PS: Crosscompiling for `aarch64` worked though, and I was also able to run via `qemu`, therefore I am really not sure if this is correct or not. This probably has to be answered by someone who understands the crosscompiling better than me.
