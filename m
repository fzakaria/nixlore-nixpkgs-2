From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apko: init at 0.3.3
Date: Tue, 24 May 2022 22:40:01 +0000
Message-ID: <169312.rc881029736@nixpkgs.nixlore.dev>
In-Reply-To: <169312.rc880793965@nixpkgs.nixlore.dev>
References: <169312@nixpkgs.nixlore.dev> <169312.rc880793965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169312#discussion_r881029736
X-GitHub-Login: SuperSandro2000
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

Hmmm, I still don't like it that way. We also cannot easily get it some other way from the fetcher... 🤔
