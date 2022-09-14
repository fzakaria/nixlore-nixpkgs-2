From: "aveltras" <aveltras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinny-desktop: add darwin support
Date: Wed, 14 Sep 2022 07:24:10 +0000
Message-ID: <190876.rc970424672@nixpkgs.nixlore.dev>
In-Reply-To: <190876.rc969240123@nixpkgs.nixlore.dev>
References: <190876@nixpkgs.nixlore.dev> <190876.rc969240123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190876#discussion_r970424672
X-GitHub-Login: aveltras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/cinny-desktop/linux.nix b/pkgs/applications/networking/instant-messengers/cinny-desktop/linux.nix
> @@ -0,0 +1,48 @@
> [...]
> +  dontBuild = true;
> +  dontWrapGApps = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    cp -r usr $out
> +
> +    # Environment variable fixes a blank window on nvidia:

Do you have anything specific in mind regarding detecting that a user is using nvidia proprietary drivers during the build ? (as we might not be using NixOS), seems a bit against nix way of doing things.
