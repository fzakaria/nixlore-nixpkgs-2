From: "simonrw" <simonrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shaka-packager: init at 2.6.1
Date: Sun, 27 Aug 2023 19:53:21 +0000
Message-ID: <231366.rc1306713849@nixpkgs.nixlore.dev>
In-Reply-To: <231366.rc1298704218@nixpkgs.nixlore.dev>
References: <231366@nixpkgs.nixlore.dev> <231366.rc1298704218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231366#discussion_r1306713849
X-GitHub-Login: simonrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/shaka-packager/default.nix b/pkgs/applications/video/shaka-packager/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  dontUnpack = true;
> +  sourceRoot = ".";
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -m755 -D $src $out/bin/packager

I'm not sure about this. I imagine when people install the package, they expect the tool to be called `packager` rather than anything else. Happy to trust your judgement and make the change if required though.
