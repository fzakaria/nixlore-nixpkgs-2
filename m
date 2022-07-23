From: "CaptainJawZ" <CaptainJawZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] furtherhance: init at 1.6.0
Date: Sat, 23 Jul 2022 21:39:10 +0000
Message-ID: <182405.rc928167413@nixpkgs.nixlore.dev>
In-Reply-To: <182405.rc928120416@nixpkgs.nixlore.dev>
References: <182405@nixpkgs.nixlore.dev> <182405.rc928120416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182405#discussion_r928167413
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

Alright, the patch works perfectly thank you so very much for the contribution! this also helps me prevent what would've been a problem with the other package I'm working on, now I know how to properly patch!

with this, I think all the suggestions have been implemented.

I have one question tho, version 1.5.3 is out now, should I wait till this current init is merged into the repo, or adjust it so this builds 1.5.3 instead of 1.5.1? 

It doesn't have any major changes other than a new icon and some translations to french, so in my opinion it can wait.
