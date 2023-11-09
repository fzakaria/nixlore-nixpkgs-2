From: "gracicot" <gracicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vcpkg: init at 2023.10.19
Date: Thu, 09 Nov 2023 12:13:04 +0000
Message-ID: <251465.rc1387916923@nixpkgs.nixlore.dev>
In-Reply-To: <251465.rc1355378124@nixpkgs.nixlore.dev>
References: <251465@nixpkgs.nixlore.dev> <251465.rc1355378124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251465#discussion_r1387916923
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vcpkg/default.nix b/pkgs/development/tools/vcpkg/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +      VCPKG_ROOT="@out@/share/vcpkg" ${vcpkg-tool}/bin/vcpkg \
> +        --x-downloads-root=$vcpkg_writable_path/downloads \
> +        --x-buildtrees-root=$vcpkg_writable_path/buildtrees \
> +        --x-packages-root=$vcpkg_writable_path/packages \
> +        "$@"
> +      '';
> +    in ''

Thanks for this one, I didn't know they had to be called explicitly. I don't see how to properly setup an install phase anywhere in the docs, the only thing I found in the manual is [this](https://nixos.org/manual/nixpkgs/stable/#ssec-install-phase), which tell very little information about how the install phase work and how to write one.

I found the relevant information here: https://github.com/jtojnar/nixpkgs-hammering/blob/main/explanations/missing-phase-hooks.md
