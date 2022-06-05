From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dragonflydb: init at 0.1.0
Date: Sun, 05 Jun 2022 17:23:53 +0000
Message-ID: <176418.rc889715487@nixpkgs.nixlore.dev>
In-Reply-To: <176418.patch.109e13db2432@nixpkgs.nixlore.dev>
References: <176418@nixpkgs.nixlore.dev> <176418.patch.109e13db2432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176418#discussion_r889715487
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/dragonflydb/default.nix b/pkgs/servers/nosql/dragonflydb/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +    cp -R --no-preserve=ownership ${rapidjson.src} ./build/third_party/rapidjson
> +    cp -R --no-preserve=ownership ${liburing.src} ./build/third_party/uring
> +    cp -R --no-preserve=ownership ${xxHash.src} ./build/third_party/xxhash
> +    cp -R --no-preserve=ownership ${abseil-cpp_202111.src} ./build/_deps/abseil_cpp-src
> +    cp -R --no-preserve=ownership ${gbenchmark.src} ./build/_deps/benchmark-src
> +    cp -R --no-preserve=ownership ${glog.src} ./build/_deps/glog-src
> +    cp -R --no-preserve=ownership ${gtest.src} ./build/_deps/gtest-src
> +    chmod -R u+w ./build/{third_party,_deps}

Can't we copy them without ownership and mode? Maybe we need to fix the perms for ``./build/third_part`` first.
