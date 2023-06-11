From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] texlive_latest: init at 2023.20230606
Date: Sun, 11 Jun 2023 19:42:16 +0000
Message-ID: <236382.rc1225911180@nixpkgs.nixlore.dev>
In-Reply-To: <236382@nixpkgs.nixlore.dev>
References: <236382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236382#discussion_r1225911180
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/latest.nix b/pkgs/tools/typesetting/tex/texlive/latest.nix
> @@ -0,0 +1,48 @@
> [...]
> +  };
> +
> +  fixedHashes = lib.optionalAttrs useFixedHashes (import ./fixedHashes.nix // import ./fixedHashes-latest-diff.nix);
> +in
> +callPackage ./default.nix {
> +  inherit version tlpdb tlpdbxz fixedHashes urlPrefixes src;
> +  texlive = texlive_latest;
> +}

E.g. could the 2023-specific overrides happen here? Likewise 2022-only patches could be specified in `frozen.nix`.
