From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosbox-x: init at v2023.10.06
Date: Mon, 02 Oct 2023 16:16:40 +0000
Message-ID: <258301.rc1342901213@nixpkgs.nixlore.dev>
In-Reply-To: <258301.patch.464c8ec98ff0@nixpkgs.nixlore.dev>
References: <258301@nixpkgs.nixlore.dev> <258301.patch.464c8ec98ff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258301#discussion_r1342901213
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/dosbox-x/default.nix b/pkgs/applications/emulators/dosbox-x/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    glib
> +    libpcap
> +    libpng
> +    libslirp
> +    libXext
> +    libxkbfile
> +    libXrandr
> +    nasm

If this is supposed to be used at build time, then it should be in `nativeBuildInputs`. `buildInputs` isn't supposed to make binaries available at build time - setting `strictDeps = true;` will enforce this separation the same way cross-compiling would (I would recommend this in general to enforce good practices).

But, is NASM *actually* being used in our case? I can only really find references to it in the vendored SDL1 which we don't use, and a vendored FLAC library where I'm not sure if that is being used for anything. Could you try to dig around and see if this is actually used for anything in the build we'd be trying to do?
