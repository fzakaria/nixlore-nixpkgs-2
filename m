From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpaw: init at 22.8.0
Date: Tue, 30 Aug 2022 20:59:05 +0000
Message-ID: <188948.rc958924512@nixpkgs.nixlore.dev>
In-Reply-To: <188948.patch.bb1b2cf2f2a2@nixpkgs.nixlore.dev>
References: <188948@nixpkgs.nixlore.dev> <188948.patch.bb1b2cf2f2a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188948#discussion_r958924512
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3882,6 +3882,10 @@ in {
>  
>    gpapi = callPackage ../development/python-modules/gpapi { };
>  
> +  gpaw = callPackage ../development/python-modules/gpaw {
> +    fftw = pkgs.fftw.override { enableMpi = true; };

If it's important that `gpaw` gets the *same* `fftw` as `libvdwxc` it might be an idea to add it to `libvdwxc`'s `passthru` and get it from there.
