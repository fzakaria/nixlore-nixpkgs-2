From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] seafile-client: 8.0.7 -> 9.0.2
Date: Mon, 29 May 2023 06:14:28 +0000
Message-ID: <223575.rc1208945979@nixpkgs.nixlore.dev>
In-Reply-To: <223575.patch.a28d962e11d3@nixpkgs.nixlore.dev>
References: <223575@nixpkgs.nixlore.dev> <223575.patch.a28d962e11d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223575#discussion_r1208945979
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/seafile-client/default.nix b/pkgs/applications/networking/seafile-client/default.nix
> @@ -1,23 +1,44 @@
> [...]
> +  buildInputs = [
> +    seafile-shared
> +    jansson
> +    libsearpc
> +  ] ++ lib.optional withShibboleth qtwebengine;
>  
>    cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" ]
>      ++ lib.optional withShibboleth "-DBUILD_SHIBBOLETH_SUPPORT=ON";

`-DCMAKE_BUILD_TYPE=Release` by default, see https://github.com/NixOS/nixpkgs/blob/5ebc55097f8134e6247dfb17808c8b732d4c7e8e/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L111
```suggestion
  cmakeFlags = lib.optional withShibboleth "-DBUILD_SHIBBOLETH_SUPPORT=ON";
```
