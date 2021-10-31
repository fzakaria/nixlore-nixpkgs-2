From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] abseil-cpp: remove cxx standard flag
Date: Sun, 31 Oct 2021 20:16:25 +0000
Message-ID: <143967.rc739870877@nixpkgs.nixlore.dev>
In-Reply-To: <143967.patch.f506ecdca92d@nixpkgs.nixlore.dev>
References: <143967@nixpkgs.nixlore.dev> <143967.patch.f506ecdca92d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143967#discussion_r739870877
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/grpc/default.nix b/pkgs/development/libraries/grpc/default.nix
> @@ -57,14 +57,14 @@ stdenv.mkDerivation rec {
>      "-DgRPC_ABSL_PROVIDER=package"
>      "-DBUILD_SHARED_LIBS=ON"
>      "-DCMAKE_SKIP_BUILD_RPATH=OFF"
> +  ] ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
> +    "-D_gRPC_PROTOBUF_PROTOC_EXECUTABLE=${buildPackages.protobuf}/bin/protoc"
> +  ] ++ lib.optionals
> +    ((stdenv.hostPlatform.useLLVM or false) && lib.versionOlder stdenv.cc.cc.version "11.0") [

```suggestion
  ] ++ lib.optionals ((stdenv.hostPlatform.useLLVM or false) && lib.versionOlder stdenv.cc.cc.version "11.0") [
```
