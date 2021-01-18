From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: init at 1.8.0
Date: Mon, 18 Jan 2021 16:03:29 +0000
Message-ID: <99330.rc559667018@nixpkgs.nixlore.dev>
In-Reply-To: <99330.patch.0202ad1ef92e@nixpkgs.nixlore.dev>
References: <99330@nixpkgs.nixlore.dev> <99330.patch.0202ad1ef92e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99330#discussion_r559667018
X-GitHub-Login: jlesquembre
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

Since the logs are also written here, shouldn't be use a different directory per project? In case we have 2 instances of the LS running at the same time
