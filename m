From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: add cuda support
Date: Sat, 07 May 2022 18:11:06 +0000
Message-ID: <171959.rc867379280@nixpkgs.nixlore.dev>
In-Reply-To: <171959.rc867378212@nixpkgs.nixlore.dev>
References: <171959@nixpkgs.nixlore.dev> <171959.rc867378212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171959#discussion_r867379280
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -228,14 +237,35 @@ stdenv.mkDerivation rec {
> [...]
>      lib.optionalString doInstallCheck "-${builtins.concatStringsSep ":" filteredTests}";
>    installCheckInputs = [ perl which sqlite ] ++ lib.optional enableS3 minio;
> +
> +  postBuild = lib.optionalString (doInstallCheck && enableCuda) ''
> +    for file in $(find . -name '*-test' -o -name '*-tests' -type f -executable); do
> +      addOpenGLRunpath "$file"
> +    done
> +  '';

It doesn't, it only looks in `$out`.
