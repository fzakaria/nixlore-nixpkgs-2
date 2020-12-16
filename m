From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-launch: init at 1.10
Date: Wed, 16 Dec 2020 11:40:50 +0000
Message-ID: <106880.rc544229993@nixpkgs.nixlore.dev>
In-Reply-To: <106880.patch.1205a6bbf948@nixpkgs.nixlore.dev>
References: <106880@nixpkgs.nixlore.dev> <106880.patch.1205a6bbf948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106880#discussion_r544229993
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xdg-launch/default.nix b/pkgs/applications/misc/xdg-launch/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "bbidulock";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-WY1TAPnXAn5GOaP9aMHar761m1MkKm4vavLlWELWUu8=";
> +  };
> +
> +  preConfigure = "./autogen.sh";

You could try putting the `autoreconfHook`  into `nativeBuildInputs` instead of calling autogen.sh
