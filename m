From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlitecpp: init 3.1.1
Date: Tue, 30 Mar 2021 17:26:34 +0000
Message-ID: <99063.rc604294001@nixpkgs.nixlore.dev>
In-Reply-To: <99063@nixpkgs.nixlore.dev>
References: <99063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99063#discussion_r604294001
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/genomicsqlite/default.nix b/pkgs/development/libraries/genomicsqlite/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  buildInputs = [ sqlite zstd sqlitecpp htslib curl ];
> +
> +  preConfigure = ''
> +    sed -i '/FetchContent_MakeAvailable/d' CMakeLists.txt
> +    sed -i 's|\''${sqlite_zstd_vfs_SOURCE_DIR}|${sqlite_zstd_vfs}|' CMakeLists.txt
> +    sed -i 's|\''${sqlite_web_vfs_SOURCE_DIR}|${sqlite_web_vfs}|' CMakeLists.txt
> +    sed -i 's|genomicsqlite|pthread libsqlite3.so.0 genomicsqlite|' loaders/CMakeLists.txt
> +  '';

Ideally, if you have some cmake knowledge, it would be nice to suggest upstream to make CMakeLists.txt able to link against these packages installed system wide and/or at least allow to not download them from the internet, by specifying a directory for their source via a cmake flag. The reason is that these kind of sed command often bitrot.
