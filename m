From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libprom: init at 0.1.1
Date: Thu, 18 Jun 2020 09:20:32 +0000
Message-ID: <90706.rc442089406@nixpkgs.nixlore.dev>
In-Reply-To: <90706.patch.ca4ca3c2f2f7@nixpkgs.nixlore.dev>
References: <90706@nixpkgs.nixlore.dev> <90706.patch.ca4ca3c2f2f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90706#discussion_r442089406
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libprom/default.nix b/pkgs/development/libraries/libprom/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ];
> +  doCheck = false;
> +
> +  patches = [
> +     # Required so CMAKE_INSTALL_PREFIX is honored, otherwise it
> +     # installs headers in /usr/include (absolute)
> +    ./fix-install-dir.patch

Is there an upstream issue or pull request? Perhaps suggest [`GNUInstallDirs`](https://cmake.org/cmake/help/latest/module/GNUInstallDirs.html) module.
