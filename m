From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: init at 1.8.0
Date: Sun, 17 Jan 2021 21:56:20 +0000
Message-ID: <99330.rc559244234@nixpkgs.nixlore.dev>
In-Reply-To: <99330.rc554311560@nixpkgs.nixlore.dev>
References: <99330@nixpkgs.nixlore.dev> <99330.rc554311560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99330#discussion_r559244234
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

I didn't do clear enough how to override the options with the script. I updated the comment in the script, hopefully is more clear now. With the script versin you can override any option (-data, -Xms1g, ...) without changing the script, (e.g.: `jdt-ls.sh -data ...` will override the -data value). I also added a new option `-java-opts`, which is basically doing the same that your `JAVA_OPTS`, but as a CLI argument (I find it a bit more convenient to use an argument when calling it from inside my editor ). If you are on java 9+ , instead of `JAVA_OPTS`, you could use `JDK_JAVA_OPTIONS`, which is supported by the jdk. One last question, I don't get how you can override the `-data` in your version, since you are using `makeWrapper`, calling `bin/jdt-language-server -data ...` will not expand to `java ... -data /dir1 -data /dir2`?
