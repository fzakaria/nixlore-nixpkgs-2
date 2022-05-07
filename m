From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: add cuda support
Date: Sat, 07 May 2022 17:58:59 +0000
Message-ID: <171959.rc867378212@nixpkgs.nixlore.dev>
In-Reply-To: <171959.patch.53e27508061e@nixpkgs.nixlore.dev>
References: <171959@nixpkgs.nixlore.dev> <171959.patch.53e27508061e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171959#discussion_r867378212
X-GitHub-Login: samuela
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

Does `addOpenGLRunpathHook` not take care of this?
