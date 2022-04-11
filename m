From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] s2n-tls: disable unsupported feature (post-quantum cryptography) on mips64
Date: Mon, 11 Apr 2022 09:44:44 +0000
Message-ID: <161163.rc847140817@nixpkgs.nixlore.dev>
In-Reply-To: <161163.patch.50dd34eed4e3@nixpkgs.nixlore.dev>
References: <161163@nixpkgs.nixlore.dev> <161163.patch.50dd34eed4e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161163#discussion_r847140817
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/s2n-tls/default.nix b/pkgs/development/libraries/s2n-tls/default.nix
> @@ -25,6 +25,8 @@ stdenv.mkDerivation rec {
>      "-DBUILD_SHARED_LIBS=ON"
>      "-DCMAKE_SKIP_BUILD_RPATH=OFF"
>      "-DUNSAFE_TREAT_WARNINGS_AS_ERRORS=OFF" # disable -Werror
> +  ] ++ lib.optionals stdenv.hostPlatform.isMips64 [
> +    "-DS2N_NO_PQ=ON"

```suggestion
    # See https://github.com/aws/s2n-tls/issues/1592 and https://github.com/aws/s2n-tls/pull/1609
    "-DS2N_NO_PQ=ON"
```
