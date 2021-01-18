From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: init at 1.8.0
Date: Mon, 18 Jan 2021 10:22:05 +0000
Message-ID: <99330.rc559459097@nixpkgs.nixlore.dev>
In-Reply-To: <99330.rc554311560@nixpkgs.nixlore.dev>
References: <99330@nixpkgs.nixlore.dev> <99330.rc554311560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99330#discussion_r559459097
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

> With the script versin you can override any option (-data, -Xms1g, ...) without changing the script, (e.g.: jdt-ls.sh -data ... will override the -data value).

I know but this isn't what I meant. I meant that adding _new_ options `-Xsome-other-option` would require you updating the script to support them. Now that you've added the `-java-opts` parameter, this has been addressed. Still, it is perhaps a little inconsistent to treat some options as special (e.g. `-Xms`, `-Xmx`, `-Dlog.level`), and allow them directly to be passed, while others must be passed via `-java-opts`. There are two different ways to specify them: `jdt-ls.sh -java-opts "-Xms1g"` or `jdt-ls.sh -Xms1g`. Not a major issue, just pointing that out.

> If you are on java 9+ , instead of JAVA_OPTS, you could use JDK_JAVA_OPTIONS, which is supported by the jdk.

This is good to know, I wasn't aware. If we are sure this will be run with `jdk15` then we can actually switch to that option. Otherwise, we should keep `JAVA_OPTS`. 

> One last question, I don't get how you can override the -data in your version, since you are using makeWrapper, calling bin/jdt-language-server -data ... will not expand to java ... -data /dir1 -data /dir2

[`makeWrapper`](https://github.com/NixOS/nixpkgs/blob/2d32864d00d5a74273e106b185380b518f72dad2/pkgs/build-support/setup-hooks/make-wrapper.sh#L30) forwards the arguments so it does expand to that! Look at the shell script produced by my derivation (do `nix-build -A jdt-language-server; cat result/bin/jdt-language-server`).

```sh
#! /nix/store/kl6lr3czkbnr6m5crcy8ffwfzbj8a22i-bash-4.4-p23/bin/bash -e
mkdir -p ${XDG_CACHE_HOME:-$HOME/.cache}/jdt-language-server
install -Dm 1777 -t ${XDG_CACHE_HOME:-$HOME/.cache}/jdt-language-server/config /nix/store/snncbxah6ihw50wbzhrj6jazypbzcxn4-jdt-language-server-0.67.0/share/config/*
exec "/nix/store/v5bq0y1fraw4648b48vfx5c4snfvsk8j-openjdk-15.0.1-ga/bin/java"  -Declipse.application=org.eclipse.jdt.ls.core.id1 -Dosgi.bundles.defaultStartLevel=4 -Declipse.product=org.eclipse.jdt.ls.core.product -Dlog.level=ALL -noverify $JAVA_OPTS -jar /nix/store/snncbxah6ihw50wbzhrj6jazypbzcxn4-jdt-language-server-0.67.0/share/java/plugins/org.eclipse.equinox.launcher_1.6.0.v20200915-1508.jar --add-modules=ALL-SYSTEM --add-opens java.base/java.util=ALL-UNNAMED --add-opens java.base/java.lang=ALL-UNNAMED -configuration "${XDG_CACHE_HOME:-$HOME/.cache}/jdt-language-server/config" -data "${XDG_CACHE_HOME:-$HOME/.cache}/jdt-language-server/data$PWD" "$@"
```
