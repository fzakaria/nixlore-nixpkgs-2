From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hadoop: package rewrite and module improvements
Date: Fri, 22 Oct 2021 12:43:51 +0000
Message-ID: <141143.rc734506819@nixpkgs.nixlore.dev>
In-Reply-To: <141143.rc734456520@nixpkgs.nixlore.dev>
References: <141143@nixpkgs.nixlore.dev> <141143.rc734456520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141143#discussion_r734506819
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/hadoop/default.nix b/pkgs/applications/networking/cluster/hadoop/default.nix
> @@ -1,180 +1,95 @@
> [...]
> -          '';
> -          # keep only *.{pom,jar,xml,sha1,so,dll,dylib} and delete all ephemeral files with lastModified timestamps inside
> -          installPhase = ''find $out/.m2 -type f -regex '.+\(\.lastUpdated\|resolver-status\.properties\|_remote\.repositories\)' -delete'';
> -          outputHashAlgo = "sha256";
> -          outputHashMode = "recursive";
> -          outputHash = dependencies-sha256;
> -        };
> +with lib;

Adding it at the top level is better than adding `with lib` for both `common` and `hadoop_3_3`
