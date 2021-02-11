From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libaom: disable runtime cpu detection on darwin
Date: Thu, 11 Feb 2021 17:32:49 +0000
Message-ID: <112685.rc574692818@nixpkgs.nixlore.dev>
In-Reply-To: <112685.patch.f0bdd10f1ae5@nixpkgs.nixlore.dev>
References: <112685@nixpkgs.nixlore.dev> <112685.patch.f0bdd10f1ae5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112685#discussion_r574692818
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libaom/default.nix b/pkgs/development/libraries/libaom/default.nix
> @@ -32,6 +32,8 @@ stdenv.mkDerivation rec {
>    cmakeFlags = [
>      "-DBUILD_SHARED_LIBS=ON"
>      "-DENABLE_TESTS=OFF"
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    "-DCONFIG_RUNTIME_CPU_DETECT=OFF"

```suggestion
  ] ++ lib.optionals stdenv.isDarwin [
    # CPU detection isn't supported on Darwin and breaks the aarch64-darwin build:
    "-DCONFIG_RUNTIME_CPU_DETECT=OFF"
```
