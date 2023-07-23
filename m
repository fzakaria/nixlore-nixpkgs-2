From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emulationstation: 2.0.1a -> 2.12.0.rp-dev
Date: Sun, 23 Jul 2023 19:28:16 +0000
Message-ID: <245067.rc1271547299@nixpkgs.nixlore.dev>
In-Reply-To: <245067.patch.3cd3df9d2baa@nixpkgs.nixlore.dev>
References: <245067@nixpkgs.nixlore.dev> <245067.patch.3cd3df9d2baa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245067#discussion_r1271547299
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/emulationstation/default.nix b/pkgs/applications/emulators/emulationstation/default.nix
> @@ -1,34 +1,72 @@
> [...]
> +      --replace '<pugixml/src/pugixml.hpp>' '<pugixml.hpp>'
> +    substituteInPlace external/CMakeLists.txt \
> +      --replace 'add_subdirectory("pugixml")' 'find_package(pugixml REQUIRED)'
> 
> -  postPatch = ''
> -    sed -i "7i #include <stack>" es-app/src/views/gamelist/ISimpleGameListView.h
> +    substituteInPlace es-core/src/resources/ResourceManager.cpp \
> +      --replace 'Utils::FileSystem::getHomePath() + "/.emulationstation/resources/"' "std::string{\"$out/resources/\"}"

Does it really work? AFAICS it looks under user HOME dir, allowing each user to customize the resources.
