From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notation: init at 1.0.0-rc.7
Date: Sun, 25 Jun 2023 15:59:20 +0000
Message-ID: <239545.rc1241227249@nixpkgs.nixlore.dev>
In-Reply-To: <239545.patch.d954e0153f63@nixpkgs.nixlore.dev>
References: <239545@nixpkgs.nixlore.dev> <239545.patch.d954e0153f63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239545#discussion_r1241227249
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/notation/default.nix b/pkgs/tools/security/notation/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-EM2QunSL88Am3zgKwgI94jET3xaVfvsa4MCtMZ3ejjU=";
> +  };
> +
> +  vendorHash = "sha256-88PCnIm7nQB8jLzrfVOyDLXWX7RZeT31n1cwvb4Qza0=";
> +
> +  # Disable e2e tests
> +  excludedPackages = [ "./test" ];

The comment shouldn't state what it is doing in this case disabling the tests, that's quite obvious but rather why they are disabled, like failing because the need an internet connection or stuff like that.
When I build locally with tests enabled they fail because of this:
```
main module (github.com/notaryproject/notation) does not contain package github.com/notaryproject/notation/test/e2e/internal/notation
```
