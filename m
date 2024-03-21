From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starsector: Pass-through CLI args
Date: Thu, 21 Mar 2024 04:16:00 +0000
Message-ID: <162738.rc1533226763@nixpkgs.nixlore.dev>
In-Reply-To: <162738.rc1469092352@nixpkgs.nixlore.dev>
References: <162738@nixpkgs.nixlore.dev> <162738.rc1469092352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162738#discussion_r1533226763
X-GitHub-Login: Shados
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

@rafaelrc7 it'd be for the best if you go ahead and do that, I'm unfortunately pretty busy at the moment. I'll close this off.
