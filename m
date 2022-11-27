From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustracer: remove (deprecated)
Date: Sun, 27 Nov 2022 12:39:53 +0000
Message-ID: <203243.rc1032924461@nixpkgs.nixlore.dev>
In-Reply-To: <203243.patch.c4f0b1dc6774@nixpkgs.nixlore.dev>
References: <203243@nixpkgs.nixlore.dev> <203243.patch.c4f0b1dc6774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203243#discussion_r1032924461
X-GitHub-Login: Mic92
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

Sorry but we cannot have overlays importing overlays from external resources. Hydra does not allow to fetch from this
and nixpkgs in general is supposed to be self-contained.

Since this project is no longer developed, should we maybe drop it from nixpkgs? https://github.com/racer-rust/racer#disclaimer
