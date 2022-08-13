From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rsskey: init at 0.2.0
Date: Sat, 13 Aug 2022 00:29:36 +0000
Message-ID: <185118.rc944971467@nixpkgs.nixlore.dev>
In-Reply-To: <185118.patch.dec78712ca04@nixpkgs.nixlore.dev>
References: <185118@nixpkgs.nixlore.dev> <185118.patch.dec78712ca04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185118#discussion_r944971467
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/markdownify/default.nix b/pkgs/development/python-modules/markdownify/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  version = "0.11.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-1hP5WyZJ2Lg8TEyy5sJM6ox99OB9QY+S+iWtDduwReA=";
> +  };
> +
> +  nativeBuildInputs = [ flake8 ];

Seems like the flake8 dependency is only needed for their lint command, which we don't use. Please remove it, as it reduces the closure size.
