From: "Leixb" <Leixb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustdesk: init at 1.1.8
Date: Sat, 19 Feb 2022 01:46:54 +0000
Message-ID: <160782.rc810429973@nixpkgs.nixlore.dev>
In-Reply-To: <160782.rc810416685@nixpkgs.nixlore.dev>
References: <160782@nixpkgs.nixlore.dev> <160782.rc810416685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160782#discussion_r810429973
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/rustdesk/default.nix b/pkgs/applications/networking/remote/rustdesk/default.nix
> @@ -0,0 +1,112 @@
> [...]
> +  # vcpkg for libopus since it does not work.
> +  cargoPatches = [
> +    ./cargo.patch
> +  ];
> +
> +  # Manually simulate a vcpkg installation so that it can link the libaries
> +  # properly.
> +  VCPKG_ROOT = "/build/source/vcpkg";

The build does need `VCPKG_ROOT`. Setting it to `./vcpkg` does not seem to work, so I settled with `export VCPKG_ROOT=$TMP`.
