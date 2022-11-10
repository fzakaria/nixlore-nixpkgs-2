From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lkrg: init at 0.9.5
Date: Thu, 10 Nov 2022 14:13:50 +0000
Message-ID: <159830.rc1019187799@nixpkgs.nixlore.dev>
In-Reply-To: <159830.patch.4a7925fcc4bf@nixpkgs.nixlore.dev>
References: <159830@nixpkgs.nixlore.dev> <159830.patch.4a7925fcc4bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159830#discussion_r1019187799
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lkrg/default.nix b/pkgs/os-specific/linux/lkrg/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "lkrg-org";
> +    repo = "lkrg";
> +    rev = "v${version}";
> +    sha256 = "sha256-+yIKkTvfVbLnFBoXSKGebB1A8KqpaRmsLh8SsNuI9Dc=";
> +  };
> +

```suggestion
  patches = [
    # can be removed as soon as a new version of LKRG comes out
    (fetchpatch {
      name = "fix-aarch64.patch";
      url = "https://github.com/lkrg-org/lkrg/commit/a4e5c00f13f7081b346bc3736e4c035e3d17d3f7.patch";
      sha256 = "1hmn85x8h7r331l5laqljk4xbhbaz5bwjdhzkjay95iz4wgpwlad";
    })
  ];

```
