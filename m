From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] box64: init at 0.1.8
Date: Mon, 23 May 2022 06:09:25 +0000
Message-ID: <173987.rc879054810@nixpkgs.nixlore.dev>
In-Reply-To: <173987.patch.ba114c44650d@nixpkgs.nixlore.dev>
References: <173987@nixpkgs.nixlore.dev> <173987.patch.ba114c44650d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173987#discussion_r879054810
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/box64/default.nix b/pkgs/applications/emulators/box64/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    python3
> +  ];
> +
> +  cmakeFlags = [
> +    "-DNOGIT=1"
> +    "-DCMAKE_BUILD_TYPE=Release"

`Release` is the default so it could be removed. If you'd prefer to leave it in case it's ever flipped to something else, please use [`cmakeBuildType`](https://github.com/NixOS/nixpkgs/blob/634141959076a8ab69ca2cca0f266852256d79ee/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L107):

```suggestion
  cmakeBuildType = "Release";
  
  cmakeFlags = [
    "-DNOGIT=1"
```
