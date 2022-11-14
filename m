From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] limine: init at 4.20230120.0
Date: Mon, 14 Nov 2022 10:22:47 +0000
Message-ID: <194841.rc1021318768@nixpkgs.nixlore.dev>
In-Reply-To: <194841.patch.894d836b7dc1@nixpkgs.nixlore.dev>
References: <194841@nixpkgs.nixlore.dev> <194841.patch.894d836b7dc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194841#discussion_r1021318768
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/bootloaders/limine/default.nix b/pkgs/tools/bootloaders/limine/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  name = "limine";
> +  version = "4.20221006.1";
> +  src = fetchurl {
> +    url = "https://github.com/limine-bootloader/limine/releases/download/v${version}/limine-${version}.tar.xz";
> +    sha256 = "sha256-BZBRhc1h6C2CMrppulz+zHcRi3Pe52+sRwQkXeMG8hk=";
> +  };
> +  nativeBuildInputs = [
> +    pkgs.autoconf

Again, no `pkgs` please. Also the auto* packages should already be here along with the binutils
