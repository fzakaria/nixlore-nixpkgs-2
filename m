From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: init at 1.8.0
Date: Sat, 23 Oct 2021 08:22:31 +0000
Message-ID: <99330.rc734941941@nixpkgs.nixlore.dev>
In-Reply-To: <99330.rc559667018@nixpkgs.nixlore.dev>
References: <99330@nixpkgs.nixlore.dev> <99330.rc559667018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99330#discussion_r734941941
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jdt-language-server/default.nix b/pkgs/development/tools/jdt-language-server/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +        --add-flags "-Dlog.level=ALL" \
> +        --add-flags "-noverify" \
> +        --add-flags "\$JAVA_OPTS" \
> +        --add-flags "-jar $launcher" \
> +        --add-flags "--add-modules=ALL-SYSTEM" \
> +        --add-flags "--add-opens java.base/java.util=ALL-UNNAMED" \
> +        --add-flags "--add-opens java.base/java.lang=ALL-UNNAMED" \
> +        --add-flags "-configuration \"${runtimePath}/config\"" \

If you look at [PR #1887](https://github.com/eclipse/eclipse.jdt.ls/pull/1887) which I also referenced in the previous comment, `-data` is discussed to be per project, but not `-configuration`. It seems like the instructions were recently discussed and revised, so I would assume they are correct
