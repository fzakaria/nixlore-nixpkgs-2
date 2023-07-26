From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] OrangePi r1 plus lts
Date: Wed, 26 Jul 2023 22:06:07 +0000
Message-ID: <230452.rc1275526011@nixpkgs.nixlore.dev>
In-Reply-To: <230452.patch.9a1ae69bd30f@nixpkgs.nixlore.dev>
References: <230452@nixpkgs.nixlore.dev> <230452.patch.9a1ae69bd30f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230452#discussion_r1275526011
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -366,6 +391,103 @@ in {
> [...]
> +  in buildUBoot {
> +    version = "2022.07";
> +    src = fetchFromGitHub {
> +      owner = "u-boot";
> +      repo = "u-boot";
> +      rev = "v2022.07";
> +      sha256 = "1EONRmYLsD0uxo+kpE6mLIYkYMU09Yt0EvSbHhj5prw=";
> +    };

We do not actually support anything else than the main version from `builtUBoot` directly in Nixpkgs.

Making sure the build works with arbitrary older revisions is an actual issue.
