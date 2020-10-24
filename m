From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.imutils: refactor
Date: Sat, 24 Oct 2020 00:10:25 +0000
Message-ID: <101513.rc511203782@nixpkgs.nixlore.dev>
In-Reply-To: <101513.patch.2f19a83ca71b@nixpkgs.nixlore.dev>
References: <101513@nixpkgs.nixlore.dev> <101513.patch.2f19a83ca71b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101513#discussion_r511203782
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imutils/default.nix b/pkgs/development/python-modules/imutils/default.nix
> @@ -2,8 +2,14 @@
>  , buildPythonPackage
>  , fetchPypi
>  , opencv3
> +, opencv4
> +, withOpenCV3 ? false
> +, withOpenCV4 ? true

I think we should choose one or other.

If there is a compelling use case, we should just have one flag to toggle to the non-default case. And just have the default case use opencv4
