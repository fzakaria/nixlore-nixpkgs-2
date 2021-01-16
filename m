From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: init at 1.8.0
Date: Sat, 16 Jan 2021 11:24:23 +0000
Message-ID: <99330.rc558842439@nixpkgs.nixlore.dev>
In-Reply-To: <99330.rc554311560@nixpkgs.nixlore.dev>
References: <99330@nixpkgs.nixlore.dev> <99330.rc554311560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99330#discussion_r558842439
X-GitHub-Login: matt-snider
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

@jlesquembre Thanks for chiming in. I took a look at your PR and made a few comments. I think the approach with the script is pretty nice, but the downside is, each new option requires a change to the script so it isn't that flexible. I think it's pretty common to use `JAVA_OPTS` for this kind of thing, so in this version, the user can specify `JAVA_OPTS="-Xmx1g -Dlog.level=ERROR"`. The other options (`-configuration` and `-data`) can actually be overridden by just passing as arguments to `bin/jdt-language-server`.  

@fzakaria Could you maybe weigh in on this? @jlesquembre has created #107424 which adds some things to this PR.
