From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: reorganize latest versions
Date: Wed, 17 Aug 2022 13:06:18 +0000
Message-ID: <186834.rc947906994@nixpkgs.nixlore.dev>
In-Reply-To: <186834.patch.45e6c607d6fe@nixpkgs.nixlore.dev>
References: <186834@nixpkgs.nixlore.dev> <186834.patch.45e6c607d6fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186834#discussion_r947906994
X-GitHub-Login: superherointj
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

```suggestion
    else if stdenv.hostPlatform.system == "i686-linux" then legacy_390;
```
Instead of warning, which is causing ofborg eval to complain, maybe would be better to check for arch i686-linux and suggest legacy_390 package instead. Thoughts?
