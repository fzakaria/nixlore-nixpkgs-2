From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] microsoft-edge: Rewrite update script to use latest version
Date: Sun, 12 Mar 2023 23:54:11 +0000
Message-ID: <219395.rc1133345496@nixpkgs.nixlore.dev>
In-Reply-To: <219395.patch.6db4d235b4d8@nixpkgs.nixlore.dev>
References: <219395@nixpkgs.nixlore.dev> <219395.patch.6db4d235b4d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219395#discussion_r1133345496
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/microsoft-edge/update.py b/pkgs/applications/networking/browsers/microsoft-edge/update.py
> @@ -0,0 +1,81 @@
> [...]
> +from urllib import request
> +
> +from debian.deb822 import Packages
> +from debian.debian_support import Version
> +
> +
> +def packages():
> +    packages_url = 'https://packages.microsoft.com/repos/edge/dists/stable/main/binary-amd64/Packages.gz'

We could reduce some code if we use ``https://packages.microsoft.com/repos/edge/dists/stable/main/binary-amd64/Packages``
