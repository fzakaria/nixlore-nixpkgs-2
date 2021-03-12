From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] musl fixes
Date: Fri, 12 Mar 2021 13:57:41 +0000
Message-ID: <115841.rc593190659@nixpkgs.nixlore.dev>
In-Reply-To: <115841.patch.e4bc5a658b9f@nixpkgs.nixlore.dev>
References: <115841@nixpkgs.nixlore.dev> <115841.patch.e4bc5a658b9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115841#discussion_r593190659
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aws-sdk-cpp/default.nix b/pkgs/development/libraries/aws-sdk-cpp/default.nix
> @@ -46,10 +46,11 @@ stdenv.mkDerivation rec {
> [...]
> -  preConfigure =
> -    ''
> -      rm aws-cpp-sdk-core-tests/aws/auth/AWSCredentialsProviderTest.cpp
> -    '';
> +  preConfigure = ''
> +    rm aws-cpp-sdk-core-tests/aws/auth/AWSCredentialsProviderTest.cpp
> +  '' + lib.optionalString (stdenv.hostPlatform.isMusl) ''
> +    rm aws-cpp-sdk-core-tests/http/HttpClientTest.cpp

@r-burns Did you build for aarch64-musl or x86_64-musl?
