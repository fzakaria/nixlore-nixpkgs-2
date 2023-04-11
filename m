From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] texlive: generate bin containers from tlpdb
Date: Tue, 11 Apr 2023 00:23:07 +0000
Message-ID: <225503.rc1162186559@nixpkgs.nixlore.dev>
In-Reply-To: <225503.rc1161999464@nixpkgs.nixlore.dev>
References: <225503@nixpkgs.nixlore.dev> <225503.rc1161999464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225503#discussion_r1162186559
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -144,6 +304,59 @@ let
> [...]
> +      )
> +      # look for scripts
> +      # the explicit list of extensions avoid non-scripts such as $binname.cmd, $binname.jar, $binname.pm
> +      # the order is relevant: $binname.sh is preferred to other $binname.*
> +      (''
> +        mkdir -p "$out/bin"
> +        for binname in "${builtins.concatStringsSep "\" \"" binfiles}" ; do
> +          target="$out/bin/$binname"

indeed! `albatross` works on my machine now
