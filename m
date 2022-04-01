From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] graalvmXX-ce: new update script & init on aarch64-darwin
Date: Fri, 01 Apr 2022 19:43:16 +0000
Message-ID: <166537.rc840873546@nixpkgs.nixlore.dev>
In-Reply-To: <166537.patch.be1232ea2ff0@nixpkgs.nixlore.dev>
References: <166537@nixpkgs.nixlore.dev> <166537.patch.be1232ea2ff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166537#discussion_r840873546
X-GitHub-Login: thiagokokada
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

I don't think those two functions make much sense anymore. This was when we used to apply a specific configuration for GraalVM 8 vs GraalVM 11.

So I think we can just add the text directly here. WDYT?
