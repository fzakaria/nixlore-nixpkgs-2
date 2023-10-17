From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] owncloud-client: 4.2.0 -> 5.0.0
Date: Tue, 17 Oct 2023 09:40:27 +0000
Message-ID: <259634.rc1361823145@nixpkgs.nixlore.dev>
In-Reply-To: <259634.rc1361074992@nixpkgs.nixlore.dev>
References: <259634@nixpkgs.nixlore.dev> <259634.rc1361074992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259634#discussion_r1361823145
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/owncloud-client/default.nix b/pkgs/applications/networking/owncloud-client/default.nix
> @@ -1,34 +1,51 @@
> [...]
>  
>  stdenv.mkDerivation rec {
>    pname = "owncloud-client";
> -  version = "4.2.0";
> +  version = "5.0.0";
>  
> -  libregraph = callPackage ./libre-graph-api-cpp-qt-client.nix { };
> +  # track src/libsync/CMakeLists.txt

The library lives in an extra repo and is properly packaged, so it should gets it's own top-level entry.

When hidden inside this application, the updater bot will not find it and if any other application wants to use it in the future which could be totally possible, people will probably not find it immediately.
