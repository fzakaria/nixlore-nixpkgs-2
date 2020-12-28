From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] adoptopenjdk-bin, graalvm11-ce, graalvm8-ce, zulu, zulu8: add support for GTK+ Look and Feel
Date: Mon, 28 Dec 2020 15:20:50 +0000
Message-ID: <107784.rc549384907@nixpkgs.nixlore.dev>
In-Reply-To: <107784.patch.6e3d7fbb7cec@nixpkgs.nixlore.dev>
References: <107784@nixpkgs.nixlore.dev> <107784.patch.6e3d7fbb7cec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107784#discussion_r549384907
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zulu/default.nix b/pkgs/development/compilers/zulu/default.nix
> @@ -33,33 +49,48 @@ in stdenv.mkDerivation {
> [...]
>      # Set JAVA_HOME automatically.
>      cat <<EOF >> $out/nix-support/setup-hook
>      if [ -z "\''${JAVA_HOME-}" ]; then export JAVA_HOME=$out; fi
>      EOF
> +  '' + lib.optionalString stdenv.isLinux ''
> +    # We cannot use -exec since wrapProgram is a function but not a command.
> +    for bin in $( find "$out" -executable -type f )
> +    do

```suggestion
    for bin in $( find "$out" -executable -type f ); do
```
