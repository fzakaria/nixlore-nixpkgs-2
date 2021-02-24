From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] io: 2015.11.11 -> 2017.09.06
Date: Wed, 24 Feb 2021 10:19:18 +0000
Message-ID: <114168.rc581833738@nixpkgs.nixlore.dev>
In-Reply-To: <114168.rc581412481@nixpkgs.nixlore.dev>
References: <114168@nixpkgs.nixlore.dev> <114168.rc581412481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114168#discussion_r581833738
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/io/default.nix b/pkgs/development/interpreters/io/default.nix
> @@ -32,6 +32,12 @@ stdenv.mkDerivation {
>      sed -ie \
>            "s/add_subdirectory(addons)/#add_subdirectory(addons)/g" \
>            CMakeLists.txt
> +    # glibc 2.32 removed sysctl.h
> +    sed -i '/sys\/sysctl.h/g' libs/iovm/source/IoSystem.c

I closed my pull request instead.
