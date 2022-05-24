From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apko: init at 0.3.3
Date: Tue, 24 May 2022 19:32:09 +0000
Message-ID: <169312.rc880879529@nixpkgs.nixlore.dev>
In-Reply-To: <169312.rc880793965@nixpkgs.nixlore.dev>
References: <169312@nixpkgs.nixlore.dev> <169312.rc880793965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169312#discussion_r880879529
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/apko/default.nix b/pkgs/development/tools/apko/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    leaveDotGit = true;
> +    postFetch = ''
> +      cd "$out"
> +      git rev-parse HEAD > $out/COMMIT
> +      # '0000-00-00T00:00:00Z'
> +      date -u -d "@$(git log -1 --pretty=%ct)" "+'%Y-%m-%dT%H:%M:%SZ'" > $out/SOURCE_DATE_EPOCH
> +      find "$out" -name .git -print0 | xargs -0 rm -rf
> +    '';

1. `src.rev` is just the tag. `v0.3.3` not the commit

2. This is the exact method of generating `SOURCE_DATE_EPOCH` recommended by https://reproducible-builds.org/docs/source-date-epoch/ so im confident its reproducable (its also what this project uses in its releases, not current build time https://github.com/chainguard-dev/apko/blob/main/Makefile#L22 )

3. The whole .git dir is cleansed so it's fine.

I maintain a couple packages this way and there hasnt been a single sha256 miss due to reproducability issues


Also a bit of a silly point but *technically* this *can* be more reproducable than fetching the tarball because gitattributes can result in github serving new tarballs with new dates every time its cached copy times out 😅

https://github.com/has2k1/plotnine/blob/main/.gitattributes#L1
