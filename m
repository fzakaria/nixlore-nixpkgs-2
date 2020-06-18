From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libprom: init at 0.1.1
Date: Thu, 18 Jun 2020 05:23:33 +0000
Message-ID: <90706.rc441974891@nixpkgs.nixlore.dev>
In-Reply-To: <90706.patch.ca4ca3c2f2f7@nixpkgs.nixlore.dev>
References: <90706@nixpkgs.nixlore.dev> <90706.patch.ca4ca3c2f2f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90706#discussion_r441974891
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libprom/default.nix b/pkgs/development/libraries/libprom/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    sha256 = "0g69s24xwrv5974acshrhnp6i8rpby8c6bhz15m3d8kpgjw3cm8f";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  doCheck = false;
> +
> +  patches = [
> +    ./prometheus-client-c-0.1.1.patch

Could you please:

1) Add a comment why this patch is necessary (although I can vaguely guess)

2) Rename it to be more descriptive (e.g. "./fix-install-dir" or something) -- `prometheus-client-c-0.1.1.patch` tells me nothing about its contents, and it's nice for people to be able to skim a derivation and get a rough handle on what it's doing.
