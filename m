From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: reorganize latest versions
Date: Wed, 17 Aug 2022 12:58:56 +0000
Message-ID: <186834.rc947899064@nixpkgs.nixlore.dev>
In-Reply-To: <186834.patch.45e6c607d6fe@nixpkgs.nixlore.dev>
References: <186834@nixpkgs.nixlore.dev> <186834.patch.45e6c607d6fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186834#discussion_r947899064
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -12,30 +12,45 @@ let
> [...]
> +  stable = if stdenv.hostPlatform.system == "x86_64-linux"
> +    then selectHighestVersion production (generic {
> +      version = "495.46";
> +      sha256_64bit = "2Dt30X2gxUZnqlsT1uqVpcUTBCV7Hs8vjUo7WuMcYvU=";
> +      settingsSha256 = "vbcZYn+UBBGwjfrJ6SyXt3+JLBeNcXK4h8mjj7qxZPk=";
> +      persistencedSha256 = "ieYqkVxe26cLw1LUgBsFSSowAyfZkTcItIzQCestCXI=";
> +    })
> +    else lib.warn "Prefer 'nvidia_x11_legacy390' over the 'nvidia_x11' alias on x86" legacy_390;

Even if we filter for `i686-linux` I believe it will still be triggered because the `pkgsi686Linux` package set is also evaluated on `x86_64-linux` and includes whatever we return here.

I'm wondering if we should just remove the alias. Since the nixos module change will handle anyone who relied on the defaults, this would only affect those on `i686` that explicitly set the package to `nvidia_x11` which would've been redundant before this change.
