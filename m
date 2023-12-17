From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plugdata: init at 0.8.0
Date: Sun, 17 Dec 2023 17:04:41 +0000
Message-ID: <253056.rc1429213377@nixpkgs.nixlore.dev>
In-Reply-To: <253056.rc1429173584@nixpkgs.nixlore.dev>
References: <253056@nixpkgs.nixlore.dev> <253056.rc1429173584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253056#discussion_r1429213377
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/plugdata/default.nix b/pkgs/applications/audio/plugdata/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +    xorg.libXinerama
> +    xorg.libXext
> +    xorg.libXcursor
> +    xorg.libXrender
> +  ])}";
> +  dontPatchELF = true; # needed or nix will try to optimize the binary by removing "useless" rpath
> +
> +  patchPhase = ''

If you overwrite patchPhase then patches breaks.
