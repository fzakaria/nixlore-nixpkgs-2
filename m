From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starsector: Pass-through CLI args
Date: Mon, 29 Jan 2024 05:28:24 +0000
Message-ID: <162738.rc1469092352@nixpkgs.nixlore.dev>
In-Reply-To: <162738.patch.d552e47c2923@nixpkgs.nixlore.dev>
References: <162738@nixpkgs.nixlore.dev> <162738.patch.d552e47c2923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162738#discussion_r1469092352
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/starsector/default.nix b/pkgs/games/starsector/default.nix
> @@ -62,12 +62,16 @@ stdenv.mkDerivation rec {
> [...]
>    postPatch = ''
>      substituteInPlace starsector.sh \
>        --replace "./jre_linux/bin/java" "${openjdk}/bin/java" \
>        --replace "./native/linux" "$out/share/starsector/native/linux" \
>        --replace "=." "=\''${XDG_DATA_HOME:-\$HOME/.local/share}/starsector" \
> -      --replace "-XX:+CompilerThreadHintNoPreempt" "-XX:+UnlockDiagnosticVMOptions -XX:-BytecodeVerificationRemote -XX:+UseConcMarkSweepGC -XX:+UseParNewGC -XX:+CMSConcurrentMTEnabled -XX:+DisableExplicitGC"
> +      --replace "-XX:+CompilerThreadHintNoPreempt" "-XX:+UnlockDiagnosticVMOptions -XX:-BytecodeVerificationRemote -XX:+UseConcMarkSweepGC -XX:+UseParNewGC -XX:+CMSConcurrentMTEnabled -XX:+DisableExplicitGC" \
> +      --replace "com.fs.starfarer.StarfarerLauncher" "com.fs.starfarer.StarfarerLauncher \"\$@\""

By inserting the cli arguments `$@` after the main class name `com.fs.starfarer.StarfarerLauncher` you are passing the arguments to the program being ran (starsector) and not the JVM.

This behaviour can be confirmed by running `java --help` and reading the relevant parts:
```
Usage: java [options] <mainclass> [args...]
...
 Arguments following the main class, source file, -jar <jarfile>,
 -m or --module <module>/<mainclass> are passed as the arguments to
 main class.
```
Also `--replace` has been deprecated in favour of `--replace-{fail,warn,quiet}`. I believe `--replace-fail` would be the most appropriate option.

The simple solution would be to move the arguments to before the main class name, as follows:
```suggestion
      --replace-fail "com.fs.starfarer.StarfarerLauncher" "\"\$@\" com.fs.starfarer.StarfarerLauncher"
```
