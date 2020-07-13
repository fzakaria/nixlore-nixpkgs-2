From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jabcode: init at git-2020-05-13
Date: Mon, 13 Jul 2020 21:23:36 +0000
Message-ID: <92697.rc453941497@nixpkgs.nixlore.dev>
In-Reply-To: <92697.rc453924697@nixpkgs.nixlore.dev>
References: <92697@nixpkgs.nixlore.dev> <92697.rc453924697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92697#discussion_r453941497
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jabcode/default.nix b/pkgs/development/libraries/jabcode/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  nativeBuildInputs =
> +    [ zlib libpng libtiff ]
> +    ++ lib.optionals (subproject != "library") [ jabcode ];
> +
> +  preConfigure = "cd src/${subdir}";
> +
> +  installPhase = if subproject == "library" then ''

Not sure about that, it does share the source as well as some of the build inputs. Also since its all in the same repo upstream, if they decide to e.g. make changes to the build system at some point, they could become more coupled in the future.
