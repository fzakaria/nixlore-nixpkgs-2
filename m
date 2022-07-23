From: "CaptainJawZ" <CaptainJawZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] furtherhance: init at 1.6.0
Date: Sat, 23 Jul 2022 21:12:30 +0000
Message-ID: <182405.rc928165560@nixpkgs.nixlore.dev>
In-Reply-To: <182405.rc928120416@nixpkgs.nixlore.dev>
References: <182405@nixpkgs.nixlore.dev> <182405.rc928120416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182405#discussion_r928165560
X-GitHub-Login: CaptainJawZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/furtherance/default.nix b/pkgs/applications/misc/furtherance/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  preInstall = ''
> +    chmod +x ../build-aux/meson/postinstall.py
> +    patchShebangs ../build-aux/meson/postinstall.py
> +    substituteInPlace ../build-aux/meson/postinstall.py \
> +      --replace /usr/local $out
> +    substituteInPlace ../build-aux/meson/postinstall.py \
> +      --replace "gtk-update-icon-cache" "gtk4-update-icon-cache"

Thank you so much for the help! I'll try it out right now, I made a rebase with all the suggested changes except this one because postInstall doesn't let the app to build, I'll test out this patch.
