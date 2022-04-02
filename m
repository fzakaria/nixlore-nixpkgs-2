From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] graalvmXX-ce: new update script & init on aarch64-darwin
Date: Sat, 02 Apr 2022 08:53:34 +0000
Message-ID: <166537.rc841046302@nixpkgs.nixlore.dev>
In-Reply-To: <166537.rc840873546@nixpkgs.nixlore.dev>
References: <166537@nixpkgs.nixlore.dev> <166537.rc840873546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166537#discussion_r841046302
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition/mkGraal.nix b/pkgs/development/compilers/graalvm/community-edition/mkGraal.nix
> @@ -194,9 +164,15 @@ let
> [...]
> -        cat <<EOF > $out/nix-support/setup-hook
> +        cat > $out/nix-support/setup-hook << EOF
>            if [ -z "\''${JAVA_HOME-}" ]; then export JAVA_HOME=$out; fi
>          EOF
> +        ${
> +        lib.optionalString (stdenv.isLinux) ''
> +          ${copyClibrariesToOut "$out/lib/svm/clibraries"}
> +          ${copyClibrariesToLib}

Jep.
