From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xu4: init at 1.4.3
Date: Mon, 06 Apr 2026 13:44:07 +0000
Message-ID: <181866.rc3039734705@nixpkgs.nixlore.dev>
In-Reply-To: <181866.rc1378130821@nixpkgs.nixlore.dev>
References: <181866@nixpkgs.nixlore.dev> <181866.rc1378130821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181866#discussion_r3039734705
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/faun/default.nix b/pkgs/development/libraries/audio/faun/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  buildInputs = [
> +    libpulseaudio
> +    libvorbis
> +  ];
> +
> +  configurePhase = ''
> +    patchShebangs .

Fixed in 82d0363e4acc — replaced custom configurePhase with dontAddPrefix + postPatch/patchShebangs + configureFlags to properly handle the non-standard space-separated --prefix argument.
