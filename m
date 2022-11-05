From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bencode: init at 0.5.0
Date: Sat, 05 Nov 2022 14:03:52 +0000
Message-ID: <199662.rc1014639875@nixpkgs.nixlore.dev>
In-Reply-To: <199662.rc1014629244@nixpkgs.nixlore.dev>
References: <199662@nixpkgs.nixlore.dev> <199662.rc1014629244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199662#discussion_r1014639875
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/bencode/default.nix b/pkgs/development/libraries/bencode/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    substituteInPlace tests/CMakeLists.txt \
> +      --replace "add_subdirectory(cmake_fetch_content)" ""
> +  '';
> +
> +  doCheck = true;
> +
> +  postInstall = ''
> +    rm -rf $out/lib64

We need to delete `lib64` because it's created by the CMake installation target (although, I don't know exactly where). Here's the file structure:
```
bencode> |-- lib
bencode> |   `-- cmake
bencode> |       `-- bencode
bencode> |           |-- bencode-config-version.cmake
bencode> |           |-- bencode-config.cmake
bencode> |           `-- bencode-targets.cmake
bencode> `-- lib64
bencode>     `-- cmake
bencode>         `-- bencode
bencode>             |-- bencode-config-version.cmake
bencode>             |-- bencode-config.cmake
bencode>             `-- bencode-targets.cmake
```
All files in there are identical.
