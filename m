From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zerobin: fix build
Date: Fri, 05 Nov 2021 13:03:54 +0000
Message-ID: <144691.rc743642982@nixpkgs.nixlore.dev>
In-Reply-To: <144691.rc743434026@nixpkgs.nixlore.dev>
References: <144691@nixpkgs.nixlore.dev> <144691.rc743434026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144691#discussion_r743642982
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/zerobin/default.nix b/pkgs/applications/networking/zerobin/default.nix
> @@ -1,10 +1,28 @@
> [...]
> +      bleach = super.bleach.overridePythonAttrs (oldAttrs: rec {
> +        version = "3.3.1";
> +
> +        src = oldAttrs.src.override {
> +          inherit version;
> +          sha256 = "sha256-MGSDpal5VHQWCtV/zj3dG1BVHpge7Y4VpYLTTO8oqvo=";
> +        };
> +      });

Oh, I'm not sure how I missed those lines down there 😅
