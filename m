From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pip: generate and install man pages
Date: Sun, 20 Aug 2023 20:09:21 +0000
Message-ID: <250398.rc1299428972@nixpkgs.nixlore.dev>
In-Reply-To: <250398.r1585955982@nixpkgs.nixlore.dev>
References: <250398@nixpkgs.nixlore.dev> <250398.r1585955982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250398#discussion_r1299428972
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-towncrier/default.nix b/pkgs/development/python-modules/sphinxcontrib-towncrier/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  version = "0.3.2a0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-fPGKycE1M//9t5TasnjGrYRfjIW/pWlC66B31UOIX6Y=";
> +  };
> +
> +  patches = [ ./0001-Update-build-system-dependencies.patch ];

Please comment about the source of the patch, whether it should me removed on the next version bump of the file, and if there is an attempt to contribute the patch upstream. Also, I personally prefer this formatting:

```nix
patches = [
  # Comment here
  ./file.patch
];
```
