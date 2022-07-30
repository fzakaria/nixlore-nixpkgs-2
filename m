From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] showmethekey: init at 1.7.3
Date: Sat, 30 Jul 2022 06:08:43 +0000
Message-ID: <183559.rc933759030@nixpkgs.nixlore.dev>
In-Reply-To: <183559.rc933757595@nixpkgs.nixlore.dev>
References: <183559@nixpkgs.nixlore.dev> <183559.rc933757595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183559#discussion_r933759030
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/showmethekey/default.nix b/pkgs/applications/video/showmethekey/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    ninja
> +    cairo
> +    pango
> +    json-glib
> +    pkg-config
> +    libevdev
> +    libinput
> +    libxkbcommon

What we're saying is that some belong in `buildInputs`. `nativeBuildInputs` is for things like build systems and `pkg-config` -- tools that have to execute during the build; this separation is done to aid cross-compilation. See [this section](https://nixos.org/manual/nixpkgs/unstable/#sec-cross-packaging) of the manual for more information.
