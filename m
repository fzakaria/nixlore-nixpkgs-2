From: "spease" <spease@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cxxopts: init at 2.2.1
Date: Thu, 28 Jan 2021 03:14:52 +0000
Message-ID: <110441.rc565791973@nixpkgs.nixlore.dev>
In-Reply-To: <110441.rc563782083@nixpkgs.nixlore.dev>
References: <110441@nixpkgs.nixlore.dev> <110441.rc563782083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110441#discussion_r565791973
X-GitHub-Login: spease
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cxxopts/default.nix b/pkgs/development/libraries/cxxopts/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jarro2783";
> +    repo = name;
> +    rev = "v${version}";
> +    sha256 = "0d3y747lsh1wkalc39nxd088rbypxigm991lk3j91zpn56whrpha";
> +  };
> +
> +  buildInputs = lib.optional enableUnicodeHelp [ icu.dev ];

With this change I get:

```
-- Checking for module 'icu-uc'
--   No package 'icu-uc' found
CMake Error at /nix/store/zqnyzfkyyys15bfgc9sr1z0098fqq6zv-cmake-3.19.2/share/cmake-3.19/Modules/FindPkgConfig.cmake:553 (message):
  A required package was not found
Call Stack (most recent call first):
  /nix/store/zqnyzfkyyys15bfgc9sr1z0098fqq6zv-cmake-3.19.2/share/cmake-3.19/Modules/FindPkgConfig.cmake:741 (_pkg_check_modules_internal)
  CMakeLists.txt:62 (pkg_check_modules)
```

when building enableUnicodeHelp
