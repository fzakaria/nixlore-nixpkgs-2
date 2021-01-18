From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: init at 1.8.0
Date: Mon, 18 Jan 2021 19:44:48 +0000
Message-ID: <99330.rc559767672@nixpkgs.nixlore.dev>
In-Reply-To: <99330.rc554311560@nixpkgs.nixlore.dev>
References: <99330@nixpkgs.nixlore.dev> <99330.rc554311560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99330#discussion_r559767672
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jdt-language-server/default.nix b/pkgs/development/tools/jdt-language-server/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    # e.g. org.eclipse.equinox.launcher_1.5.800.v20200727-1323.jar
> +    launcher="$(ls $out/share/java/plugins/org.eclipse.equinox.launcher_* | sort -V | tail -n1)"
> +
> +    # jdt-language-server needs to write to the config location, so we create a temp
> +    # directory each time and copy the config_{linux,mac}/ folders there
> +    runtime_dir=''${XDG_CACHE_HOME:-$HOME/.cache}/jdt-language-server
> +
> +    makeWrapper ${jdk}/bin/java $out/bin/jdt-language-server \

Now I get it, thanks for clarifying it. I didn't know that the second argument wins. Is that always the case? Not sure if we can rely on that behavior, I didn't find anything about it in jdt.ls documentation.
What about `JAVA_OPTS`? It also looks like that the second option has preference here, but it seems fragile, I think that relying on the order of the options is not a good idea.
