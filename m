From: "mofrim" <mofrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Sun, 25 Apr 2021 21:35:03 +0000
Message-ID: <120479.rc619882082@nixpkgs.nixlore.dev>
In-Reply-To: <120479.rc619639762@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev> <120479.rc619639762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#discussion_r619882082
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mapbox-earcut/default.nix b/pkgs/development/python-modules/mapbox-earcut/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "skogler";
> +    repo = "mapbox_earcut_python";
> +    rev = "257c2c82819acf72b2b757f200c160e55b9427fc";
> +    sha256 = "14z2vj13a1qcaqc6jvg00f367la5470bclvfi9mmlvpac3hhhywd";
> +    };
> +
> +    nativeBuildInputs = [ setuptools ];

No. But it is required at buildtime. So I thought putting in into `nativeBuildInputs` wouldn't be a bad idea. Isn't `nativeBuildInputs` meant for specifying buildtime deps? I know i don't need to specify this because `setuptoolsBuildPhase` will automatically use `setuptools`.
