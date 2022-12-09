From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libwebsockets: use multiple outputs
Date: Fri, 09 Dec 2022 09:17:07 +0000
Message-ID: <205146.rc1044241133@nixpkgs.nixlore.dev>
In-Reply-To: <205146.patch.7fb1be82f4e1@nixpkgs.nixlore.dev>
References: <205146@nixpkgs.nixlore.dev> <205146.patch.7fb1be82f4e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205146#discussion_r1044241133
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libwebsockets/default.nix b/pkgs/development/libraries/libwebsockets/default.nix
> @@ -34,6 +36,11 @@ stdenv.mkDerivation rec {
>    ++ lib.optional withExternalPoll "-DLWS_WITH_EXTERNAL_POLL=ON";
>  
>    postInstall = ''
> +    # Fix path that will be incorrect on move to "dev" output.
> +    substituteInPlace \
> +      "$out/lib/cmake/libwebsockets/LibwebsocketsTargets-release.cmake" \
> +      --replace "\''${_IMPORT_PREFIX}" "$out"

```suggestion
    substituteInPlace "$out/lib/cmake/libwebsockets/LibwebsocketsTargets-release.cmake" \
      --replace "\''${_IMPORT_PREFIX}" "$out"
```

Also we should rather fix the cmake file to use the correct variable.
