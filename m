From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: init at 1.8.0
Date: Mon, 18 Jan 2021 15:06:59 +0000
Message-ID: <99330.rc559629592@nixpkgs.nixlore.dev>
In-Reply-To: <99330.rc554311560@nixpkgs.nixlore.dev>
References: <99330@nixpkgs.nixlore.dev> <99330.rc554311560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99330#discussion_r559629592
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

> makeWrapper forwards the arguments so it does expand to that! 

I get that adding an argument it's ok, but how to overwrite an argument? Maybe I'm missing something, but if the (simplified) version of the script produced by your derivation (`result/bin/jdt-language-server`) is:
```bash
exec "java" -Dlog.level=ALL -jar launcher.jar -data $HOME/.cache/jdt.ls/data "$@"
```
running
```bash
jdt-language-server -Dlog.level=INFO -data /tmp/jdtls_data -foo bar
```

expands to 
```bash
exec "java" -Dlog.level=ALL -jar launcher.jar -data $HOME/.cache/jdt.ls/data -Dlog.level=INFO -data tmp/jdtls_data -foo bar
```

been able to add the `-foo` arguments it's nice, but it's not possible to overwrite the `-Dlog.level` nor the `-data` arguments

> I know but this isn't what I meant. I meant that adding new options -Xsome-other-option would require you updating the script to support them. Now that you've added the -java-opts parameter, this has been addressed. Still, it is perhaps a little inconsistent to treat some options as special (e.g. -Xms, -Xmx, -Dlog.level), and allow them directly to be passed, while others must be passed via -java-opts. There are two different ways to specify them: jdt-ls.sh -java-opts "-Xms1g" or jdt-ls.sh -Xms1g. Not a major issue, just pointing that out.

I agree that having multiple ways to update some arguments can be confusing. I'm not opposed to remove -Xms and -Xmx, maybe is better that way. I wanted to provide some sensible defaults, while providing an option to overwrite those values, but maybe I'm over-engineering it.
But I still think it would be a good idea to keep the `-java-opts` AND the `JAVA_OPTS` (or `JDK_JAVA_OPTIONS`). You will use only one, but depending where you call the command, one is more convenient. For example, in a vim script, feels more natural to use the argument, while in a shell script the env variable looks fine.
