From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nheko Matrix client with with Spaces support
Date: Wed, 11 Aug 2021 18:34:02 +0000
Message-ID: <129715.rc687078714@nixpkgs.nixlore.dev>
In-Reply-To: <129715.patch.27e470bf7d99@nixpkgs.nixlore.dev>
References: <129715@nixpkgs.nixlore.dev> <129715.patch.27e470bf7d99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129715#discussion_r687078714
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/nheko/default.nix b/pkgs/applications/networking/instant-messengers/nheko/default.nix
> @@ -69,8 +83,13 @@ mkDerivation rec {
>        libnice
>      ]);
>  
> +  preConfigure = ''
> +    substituteInPlace CMakeLists.txt --replace "# Fixup bundled keychain include dirs" "find_package(Boost COMPONENTS iostreams system  thread REQUIRED)"

The line is too long
```suggestion
    substituteInPlace CMakeLists.txt --replace \
      "# Fixup bundled keychain include dirs" \
      "find_package(Boost COMPONENTS iostreams system  thread REQUIRED)"
```
