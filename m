From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rstudio: 1.2.5042 -> 1.4.1717
Date: Wed, 29 Sep 2021 19:32:20 +0000
Message-ID: <139887.rc718823360@nixpkgs.nixlore.dev>
In-Reply-To: <139887.rc718703328@nixpkgs.nixlore.dev>
References: <139887@nixpkgs.nixlore.dev> <139887.rc718703328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139887#discussion_r718823360
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
> @@ -1,141 +1,200 @@
> [...]
> -          ln -sv $i dependencies/common/dictionaries/
> -        done
> +  preConfigure = ''
> +    mkdir dependencies/dictionaries
> +    for dict in ${builtins.concatStringsSep " " dictionaries}; do
> +      for i in "$dict/share/hunspell/"*; do
> +        ln -s $i dependencies/dictionaries/
>        done

currently the size is 98M and of that the lib/rstudio/resources/dictionaries is 53,5K

the bundled pandoc binary is 33M `lib/rstudio/bin/pandoc` so i'll change this https://github.com/rstudio/rstudio/blob/eb0c3bdba0dd34818cf3e260b0e9938485197d00/src/cpp/session/include/session/SessionConstants.hpp#L133
to the system pandoc
