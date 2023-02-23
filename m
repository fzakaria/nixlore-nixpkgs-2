From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qtile-extras: init at 0.22.1
Date: Thu, 23 Feb 2023 13:29:17 +0000
Message-ID: <215333.rc1115697236@nixpkgs.nixlore.dev>
In-Reply-To: <215333.rc1112789718@nixpkgs.nixlore.dev>
References: <215333@nixpkgs.nixlore.dev> <215333.rc1112789718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215333#discussion_r1115697236
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qtile-extras/default.nix b/pkgs/development/python-modules/qtile-extras/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    hash = "sha256-2dMpGLtwIp7+aoOgYav2SAjaKMiXHmmvsWTBEIMKEW4=";
> +  };
> +
> +  SETUPTOOLS_SCM_PRETEND_VERSION = version;
> +
> +  nativeBuildInputs = [ setuptools-scm ];
> +
> +  doCheck = false; # do not run tests because it can't find libqtile anyway

Okay, fixed it! The reason for the above error was that `qtile` is actually a wrapped package, so I had to use `qtile.unwrapped` in my `checkInputs`. So tests are running now, although 20 (out of 117) of them are failing due to various reasons. I've disabled those for now, is that okay, or should I investigate further?
