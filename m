From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openocd-rp2040: init at version 0.12.0
Date: Tue, 11 Jul 2023 20:45:54 +0000
Message-ID: <179713.rc1260262859@nixpkgs.nixlore.dev>
In-Reply-To: <179713.rc1246876570@nixpkgs.nixlore.dev>
References: <179713@nixpkgs.nixlore.dev> <179713.rc1246876570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179713#discussion_r1260262859
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/openocd-rp2040/default.nix b/pkgs/development/embedded/openocd-rp2040/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "openocd-rp2040";
> +  version = "0.11.0";
> +  src = fetchgit {
> +    url = "https://github.com/raspberrypi/openocd";
> +    rev = "228ede43db3665e470d2e518730de013a8c74411";
> +    sha256 = "sha256-NrN01BdkLlM9nHilpOSarJvlDWFCVMVInLP/l7GoCIc=";
> +    leaveDotGit = true;

We usually want to avoid using `leaveDotGit` as much as possible to the point where we write patches to patch out sections that would need it since `leaveDotGit` isn't really reproducible.
