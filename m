From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] texlive_latest: init at 2023.20230606
Date: Sun, 11 Jun 2023 21:40:14 +0000
Message-ID: <236382.rc1225933981@nixpkgs.nixlore.dev>
In-Reply-To: <236382.rc1225912807@nixpkgs.nixlore.dev>
References: <236382@nixpkgs.nixlore.dev> <236382.rc1225912807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236382#discussion_r1225933981
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/frozen.nix b/pkgs/tools/typesetting/tex/texlive/frozen.nix
> @@ -0,0 +1,36 @@
> [...]
> +      # tlnet-final snapshot; used when texlive.tlpdb is frozen
> +      # the TeX Live yearly freeze typically happens in mid-March
> +      "http://ftp.math.utah.edu/pub/tex/historic/systems/texlive/${toString texliveYear}/tlnet-final"
> +      "ftp://tug.org/texlive/historic/${toString texliveYear}/tlnet-final"
> +    ];
> +
> +  tlpdbxz = fetchurl {
> +    urls = map (up: "${up}/tlpkg/texlive.tlpdb.xz") urlPrefixes;

it actually is slightly different in `latest.nix` as we explicitly select the last mirror there. But this also works for the frozen.version, so it could be factored out
