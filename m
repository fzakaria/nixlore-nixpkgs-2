From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] sage: 9.4 -> 9.5
Date: Mon, 10 Jan 2022 19:15:43 +0000
Message-ID: <140889.rc781479286@nixpkgs.nixlore.dev>
In-Reply-To: <140889.rc724547108@nixpkgs.nixlore.dev>
References: <140889@nixpkgs.nixlore.dev> <140889.rc724547108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140889#discussion_r781479286
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/python-modules/sage-setup.nix b/pkgs/applications/science/math/sage/python-modules/sage-setup.nix
> @@ -0,0 +1,20 @@
> +{ buildPythonPackage
> +, sage-src
> +, pkgconfig # the python module, not the pkg-config alias

This is technically true, but the similar name is confusing to most people; it was added to `sagelib.nix` post-#116594, which landed after pkgconfig was already an alias. I understand the concern, but I personally don't think this pollutes the file and it may prevent future breakage. I'll make sure to remove the comment if/when this file gets moved outside the sage directory.
