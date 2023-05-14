From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-one-mono: init at 1.0.0
Date: Sun, 14 May 2023 19:16:14 +0000
Message-ID: <231784.rc1193195895@nixpkgs.nixlore.dev>
In-Reply-To: <231784.patch.00a845e3ac40@nixpkgs.nixlore.dev>
References: <231784@nixpkgs.nixlore.dev> <231784.patch.00a845e3ac40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231784#discussion_r1193195895
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/intel-one-mono/default.nix b/pkgs/data/fonts/intel-one-mono/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  version = "1.0.0";
> +
> +  src = fetchzip {
> +    # currently v1.0.0 tag actually doesn't have any files, so using latest commit
> +    url = "https://github.com/intel/intel-one-mono/releases/download/V${version}/ttf.zip";
> +    sha256 = "sha256-4XE4HS25TlwXzAh41WJS3d7T2U/qO3Hm4zlvMcgEnpU=";
> +    stripRoot = false;
> +  };

There's also an `otf.zip`. Ideally we should install both opentype & truetype fonts.

Something like this should work:
```suggestion
  # currently v1.0.0 tag actually doesn't have any files, so using latest commit
  srcs = [
    (fetchzip {
      url = "https://github.com/intel/intel-one-mono/releases/download/V${version}/otf.zip";
      sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA";
      stripRoot = false;
    })
    (fetchzip {
      url = "https://github.com/intel/intel-one-mono/releases/download/V${version}/ttf.zip";
      sha256 = "sha256-4XE4HS25TlwXzAh41WJS3d7T2U/qO3Hm4zlvMcgEnpU=";
      stripRoot = false;
    })
  ];
```
