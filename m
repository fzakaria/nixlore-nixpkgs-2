From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] texlive: generate bin containers from tlpdb
Date: Mon, 10 Apr 2023 19:09:23 +0000
Message-ID: <225503.rc1161999464@nixpkgs.nixlore.dev>
In-Reply-To: <225503.patch.9822bbfc3395@nixpkgs.nixlore.dev>
References: <225503@nixpkgs.nixlore.dev> <225503.patch.9822bbfc3395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225503#discussion_r1161999464
X-GitHub-Login: apfelkuchen6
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

this approach should also fix #223923 as the wrapper created in `combine` now calls the correctly named `albatross` script.
