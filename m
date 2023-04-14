From: "dacioromero" <dacioromero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gnome-feeds: 0.16.2 -> 2.2.0
Date: Fri, 14 Apr 2023 02:46:59 +0000
Message-ID: <217060.rc1166224525@nixpkgs.nixlore.dev>
In-Reply-To: <217060.rc1165442380@nixpkgs.nixlore.dev>
References: <217060@nixpkgs.nixlore.dev> <217060.rc1165442380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217060#discussion_r1166224525
X-GitHub-Login: dacioromero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/syndom/default.nix b/pkgs/development/python-modules/syndom/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    owner = "gabmus";
> +    repo = "syndication-domination";
> +    rev = "75920321062d682437f3fb0319dad227d8b18f6c";
> +    sha256 = "sha256-fOlE9CsNcmGkVBXaqYHxLDWB8voeRp46+dZYIJIwg7o=";
> +  };
> +
> +  # Python 2.x is not supported.
> +  disabled = !isPy3k;

You're right pybind11 says it supports Python 3.6+. I based this off of gst-python and other modules with `format = "other"` which have the attribute set after `src`. Moved it to be below `version` and next to format.

[pkgs/development/python-modules/syndom/default.nix](https://github.com/NixOS/nixpkgs/blob/aa087eb3af9621b2a062853d8cb1e36b8e4e611a/pkgs/development/python-modules/gst-python/default.nix)
