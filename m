From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emulationstation: 2.0.1a -> 2.12.0.rp-dev
Date: Mon, 24 Jul 2023 07:23:58 +0000
Message-ID: <245067.rc1271852130@nixpkgs.nixlore.dev>
In-Reply-To: <245067.rc1271547299@nixpkgs.nixlore.dev>
References: <245067@nixpkgs.nixlore.dev> <245067.rc1271547299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245067#discussion_r1271852130
X-GitHub-Login: tfc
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

It works, yes. They are [checking multiple paths here](https://github.com/RetroPie/EmulationStation/blob/master/es-core/src/resources/ResourceManager.cpp#L31).
I can change it to one of the other tries, so it's easier to customize it.

I wanted to see first if this kind of patching seems acceptable to others at all.
