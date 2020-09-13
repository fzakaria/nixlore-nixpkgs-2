From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-snap7: init 0.11
Date: Sun, 13 Sep 2020 05:04:13 +0000
Message-ID: <97881.rc487481960@nixpkgs.nixlore.dev>
In-Reply-To: <97881.rc487480074@nixpkgs.nixlore.dev>
References: <97881@nixpkgs.nixlore.dev> <97881.rc487480074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97881#discussion_r487481960
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-snap7/default.nix b/pkgs/development/python-modules/python-snap7/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  prePatch = ''
> +    substituteInPlace snap7/common.py \
> +      --replace "lib_location = None" "lib_location = '${snap7}/lib/libsnap7.so'"
> +  '';
> +
> +  # Tests are broken in this release, future release should fix this
> +  doCheck = false;

in fact we will always have a problem, they expect some test to be run as root in order to open privileged tcp port ...
