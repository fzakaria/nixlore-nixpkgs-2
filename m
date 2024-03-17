From: "necauqua" <necauqua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starsector: Pass-through CLI args
Date: Sun, 17 Mar 2024 13:25:23 +0000
Message-ID: <162738.rc1527512312@nixpkgs.nixlore.dev>
In-Reply-To: <162738.rc1469092352@nixpkgs.nixlore.dev>
References: <162738@nixpkgs.nixlore.dev> <162738.rc1469092352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162738#discussion_r1527512312
X-GitHub-Login: necauqua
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

@rafaelrc7 another thing is that without the `-XX:+UnlockDiagnosticVMOptions -XX:-BytecodeVerificationRemote` the game would not run (unless they fixed their obfuscator, idk, then they are not needed at all), I see that you made it into `--replace-warn`, I feel like it should be added as part of some `--replace-fail`

Or just give up and write our own startup script from scratch instead of replacing the original by bits and pieces so much :)
