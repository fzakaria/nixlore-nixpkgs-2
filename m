From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hut: init at unstable-2022-03-02
Date: Thu, 10 Mar 2022 18:12:27 +0000
Message-ID: <162663.rc824013347@nixpkgs.nixlore.dev>
In-Reply-To: <162663.rc823998010@nixpkgs.nixlore.dev>
References: <162663@nixpkgs.nixlore.dev> <162663.rc823998010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162663#discussion_r824013347
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/hut/default.nix b/pkgs/applications/version-management/git-and-tools/hut/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  postBuild = ''
> +    make $makeFlags completions doc/hut.1
> +  '';
> +
> +  preInstall = ''
> +    make $makeFlags install
> +  '';

No, this is `buildGoModule`, not `mkDerivation`. `buildGoModule`'s `installPhase` simply copies the binaries, and does not call make, but here we want to install the completions and manual page too
