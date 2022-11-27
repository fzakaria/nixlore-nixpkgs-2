From: "seanrmurphy" <seanrmurphy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustracer: remove (deprecated)
Date: Sun, 27 Nov 2022 14:10:00 +0000
Message-ID: <203243.rc1032938413@nixpkgs.nixlore.dev>
In-Reply-To: <203243.rc1032924461@nixpkgs.nixlore.dev>
References: <203243@nixpkgs.nixlore.dev> <203243.rc1032924461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203243#discussion_r1032938413
X-GitHub-Login: seanrmurphy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/racer/default.nix b/pkgs/development/tools/rust/racer/default.nix
> @@ -1,22 +1,48 @@
> [...]
> +in
> +with import <nixpkgs>
> +{
> +  overlays = [
> +    (import (fetchTarball "https://github.com/oxalica/rust-overlay/archive/master.tar.gz"))
> +    rustPinnedChannelOverlay
> +  ];
> +};

Thanks for the feedback @Mic92 - I'm new to this so was not aware of the overlay constraint; I was just focused on getting the package built.

Yep - removing it makes sense; I can modify this PR accordingly.
