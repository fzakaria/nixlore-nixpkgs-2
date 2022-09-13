From: "aveltras" <aveltras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinny-desktop: add darwin support
Date: Tue, 13 Sep 2022 07:19:50 +0000
Message-ID: <190876.rc969240123@nixpkgs.nixlore.dev>
In-Reply-To: <190876.patch.0483e5266bdc@nixpkgs.nixlore.dev>
References: <190876@nixpkgs.nixlore.dev> <190876.patch.0483e5266bdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190876#discussion_r969240123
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

that fix was removed from the initial PR as it was deemed the place to set the environment variable was in user configuration since it depends on user setup (nvidia or not) and not in package
