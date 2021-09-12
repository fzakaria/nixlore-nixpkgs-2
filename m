From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ite-backlight: init at v1.1
Date: Sun, 12 Sep 2021 07:38:18 +0000
Message-ID: <137129.rc706777834@nixpkgs.nixlore.dev>
In-Reply-To: <137129.rc706607776@nixpkgs.nixlore.dev>
References: <137129@nixpkgs.nixlore.dev> <137129.rc706607776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137129#discussion_r706777834
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/ite-backlight/default.nix b/pkgs/misc/ite-backlight/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    ninja
> +    pkg-config
> +    meson
> +    cpp-gsl
> +    boost

Yep; `boost` is only needed for it's `string` template library.  I believe all the code gets instantiated at compile time so there is no run-time dependency.
