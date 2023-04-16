From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arianna: init at 1.0.0
Date: Sun, 16 Apr 2023 16:48:47 +0000
Message-ID: <226105.rc1167974999@nixpkgs.nixlore.dev>
In-Reply-To: <226105.rc1167960522@nixpkgs.nixlore.dev>
References: <226105@nixpkgs.nixlore.dev> <226105.rc1167960522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226105#discussion_r1167974999
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/arianna/default.nix b/pkgs/applications/office/arianna/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +mkDerivation rec {
> +  pname = "arianna";
> +  version = "1.0.0";
> +
> +  src = fetchurl {
> +    url = "mirror://kde/stable/arianna/arianna-${version}.tar.xz";
> +    hash = "sha256-UZnetRo0ozBMCOoIz56qExv92uZ8dyaW5cgI835vARs=";
> +  };

`fetchgit` is generally slower and has more overhead than fetching tarballs. This is one of the main reasons why `fetchFromGitHub` and `fetchFromGitLab` exist (they download tarballs and don't use git).

Is there any reason not to use the well-mirrored official release tarballs?
