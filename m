From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.flake8-future-import: fix build
Date: Tue, 09 Nov 2021 10:35:13 +0000
Message-ID: <144650.rc745487419@nixpkgs.nixlore.dev>
In-Reply-To: <144650.patch.f98248acde3a@nixpkgs.nixlore.dev>
References: <144650@nixpkgs.nixlore.dev> <144650.patch.f98248acde3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144650#discussion_r745487419
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-flake8/default.nix b/pkgs/development/python-modules/pytest-flake8/default.nix
> @@ -15,6 +17,14 @@ buildPythonPackage rec {
>      sha256 = "f0259761a903563f33d6f099914afef339c085085e643bee8343eb323b32dd6b";
>    };
>  
> +  # see https://github.com/tholo/pytest-flake8/pull/82/commits
> +  flake8-4-compatibility-patch = fetchurl {
> +    url = "https://github.com/tholo/pytest-flake8/commit/eda4ef74c0f25b856fe282742ea206b21e94c24c.patch";
> +    sha256 = "001ciy19dhsqa88rhb2b51g5sb0k4s3pz0zk2a191rnib65ll07x";
> +  };

´Please use fetchPatch and inline it into patches.
