From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] process-cpp: init at unstable-2021-05-11
Date: Tue, 27 Dec 2022 16:31:57 +0000
Message-ID: <207839.rc1057776661@nixpkgs.nixlore.dev>
In-Reply-To: <207839.patch.16fe46f48e6a@nixpkgs.nixlore.dev>
References: <207839@nixpkgs.nixlore.dev> <207839.patch.16fe46f48e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207839#discussion_r1057776661
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/process-cpp/default.nix b/pkgs/development/libraries/process-cpp/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  postPatch = ''
> +    # Disable tests, seem to fail on NixOS
> +    sed -i '/tests/d' CMakeLists.txt
> +  '';
> +
> +  nativeBuildInputs = [
> +    cmake
> +    extra-cmake-modules

[`extra-cmake-modules`](https://invent.kde.org/frameworks/extra-cmake-modules) != [`cmake-extras`](https://gitlab.com/ubports/development/core/cmake-extras/). This actually expects `cmake-extras` which would be a new package… Except that with `tests` not being entered due to the `postPatch` there's nothing left that actually needs its modules, so this can just be removed.

[Only `pkg-config` is left as a dependency](https://gitlab.com/ubports/development/core/lib-cpp/process-cpp/-/blob/ee6d99a3278343f5fdcec7ed3dad38763e257310/CMakeLists.txt#L22):
```suggestion
    pkg-config
```
