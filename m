From: "RealityAnomaly" <RealityAnomaly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcamera: init at 1.0.0
Date: Wed, 07 Jul 2021 17:56:16 +0000
Message-ID: <129387.rc665591901@nixpkgs.nixlore.dev>
In-Reply-To: <129387.rc664961794@nixpkgs.nixlore.dev>
References: <129387@nixpkgs.nixlore.dev> <129387.rc664961794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129387#discussion_r665591901
X-GitHub-Login: RealityAnomaly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcamera/default.nix b/pkgs/development/libraries/libcamera/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +  postPatch = ''
> +    patchShebangs utils/
> +  '';
> +
> +  buildInputs = [
> +    # core requirements
> +    python3Packages.pyyaml

For some reason `python3.withPackages` does not work at all here - I get `ModuleNotFoundError: No module named 'jinja2'`, but I can confirm if I at least move the packages into `nativeBuildInputs` the build still works. I've done this.
