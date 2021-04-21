From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3.pkgs.scancode-toolkit: init at 21.3.31
Date: Wed, 21 Apr 2021 07:14:35 +0000
Message-ID: <120009.rc617259838@nixpkgs.nixlore.dev>
In-Reply-To: <120009.rc617112799@nixpkgs.nixlore.dev>
References: <120009@nixpkgs.nixlore.dev> <120009.rc617112799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120009#discussion_r617259838
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scancode-toolkit/default.nix b/pkgs/development/python-modules/scancode-toolkit/default.nix
> @@ -0,0 +1,112 @@
> [...]
> +
> +  # * dparse2 is a "Temp fork for Python 2 support", but pdfminer requires
> +  # Python 3, so it's "fine" to leave dparse2 unpackaged and use the "normal"
> +  # version
> +  # * ftfy was pinned for similar reasons (to support Python 2), but rather than
> +  # packaging an older version, I figured it would be better to remove the
> +  # erroneous (at least for our usage) version bound
> +  preBuild = ''

Hm, why should this go to `postBuild`? Finagling build-time dependencies won't work if I do it, well, after the build occurs (by which point the build will already have errored out).
