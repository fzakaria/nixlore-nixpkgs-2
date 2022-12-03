From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] vivado: init at 2017.2
Date: Sat, 03 Dec 2022 00:07:53 +0000
Message-ID: <93436.rc1038641722@nixpkgs.nixlore.dev>
In-Reply-To: <93436.rc1037721067@nixpkgs.nixlore.dev>
References: <93436@nixpkgs.nixlore.dev> <93436.rc1037721067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93436#discussion_r1038641722
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/vivado/default.nix b/pkgs/applications/science/electronics/vivado/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
> +         tps/lnx64/jre/bin/java
> +  '';
> +
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    # generate an installation config file

This, along with pretty much everything else, I took from the original derivation (see [this](https://github.com/lukaslaobeyer/nix-fpgapkgs/issues/1)). Do you want something changed from it? Some of these settings could probably exposed so that someone can customize them more easily.
