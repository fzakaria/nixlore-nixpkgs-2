From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xu4: init at 1.4.3
Date: Mon, 06 Apr 2026 13:44:43 +0000
Message-ID: <181866.rc3039737350@nixpkgs.nixlore.dev>
In-Reply-To: <181866.rc1346654651@nixpkgs.nixlore.dev>
References: <181866@nixpkgs.nixlore.dev> <181866.rc1346654651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181866#discussion_r3039737350
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xu4/default.nix b/pkgs/games/xu4/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    libXcursor
> +    libxml2
> +    faun
> +  ];
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  # there's no `install` target

Thanks for the pointer — the install target does exist in later versions, but for 1.3 it is missing so the custom installPhase remains necessary. The binary is now placed under $out/libexec/xu4 (with a makeWrapper symlink at $out/bin/xu4) as suggested.
