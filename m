From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] groff: 1.22.4 -> 1.23.0
Date: Thu, 06 Jul 2023 21:40:30 +0000
Message-ID: <241870.rc1254947338@nixpkgs.nixlore.dev>
In-Reply-To: <241870.patch.ac63d48eb174@nixpkgs.nixlore.dev>
References: <241870@nixpkgs.nixlore.dev> <241870.patch.ac63d48eb174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241870#discussion_r1254947338
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/groff/default.nix b/pkgs/tools/text/groff/default.nix
> @@ -14,31 +14,15 @@
> [...]
>    };
>  
>    outputs = [ "out" "man" "doc" "info" "perl" ];
>  
> -  # Parallel build is failing for missing depends. Known upstream as:
> -  #   https://savannah.gnu.org/bugs/?62084
> -  #   fixed, planned release: 1.23.0
> -  enableParallelBuilding = false;

Consider enabling parallelism here with `enableParallelBuilding = true;`. `groff` is a good example of a package where it has a visible benefit: on my machines parallel build takes 20 seconds (mainly in `./configure`) while sequential takes 52s.
