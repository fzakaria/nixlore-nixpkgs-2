From: "davegallant" <davegallant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] awscli2: 2.1.35 -> 2.2.1
Date: Sat, 08 May 2021 14:17:26 +0000
Message-ID: <121643.rc628756455@nixpkgs.nixlore.dev>
In-Reply-To: <121643.rc628105369@nixpkgs.nixlore.dev>
References: <121643@nixpkgs.nixlore.dev> <121643.rc628105369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121643#discussion_r628756455
X-GitHub-Login: davegallant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/awscrt/default.nix b/pkgs/development/python-modules/awscrt/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    sha256 = "sha256-G/bf2AzWp8AHL4of0zfX3jIYyTtmTLBIC2ZKiMi19c0=";
> +  };
> +
> +  postPatch = ''
> +    export PATH="${cmake}/bin:$PATH"
> +    export PATH="${gcc10}/bin:$PATH"
> +    export PATH="${perl}/bin:$PATH"
> +  '';

:+1: This works for all but gcc. For some reason, it's complaining that gcc is 9.3.0 :/ 

```
--- Building dependency: aws-lc (RelWithDebInfo) ---
/nix/store/8pw57aanfrg83c7kqg30hsb74i503f6a-cmake-3.19.7/bin/cmake -DCMAKE_PREFIX_PATH=/build/awscrt-0.11.13/build/deps/install -DCMAKE_INSTALL_PREFIX=/build/awscrt-0.11.13/build/deps/install -DBUILD_SHARED_LIBS=OFF -DCMAKE_BUILD_TYPE=RelWithDebInfo -DBUILD_TESTING=OFF -DCMAKE_POSITION_INDEPENDENT_CODE=ON -DBUILD_LIBSSL=OFF /build/awscrt-0.11.13/crt/aws-lc
-- The C compiler identification is GNU 9.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/h8waayiawibip53lsvlc8fixfwlxqkpk-gcc-wrapper-9.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
CMake Error at CMakeLists.txt:39 (message):
  GCC 9.3.0 is not supported.
```

It wants to use gcc9 even when gcc is not specified at all.
