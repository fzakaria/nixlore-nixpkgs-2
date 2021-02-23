From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] io: 2015.11.11 -> 2017.09.06
Date: Tue, 23 Feb 2021 21:46:48 +0000
Message-ID: <114168.rc581412481@nixpkgs.nixlore.dev>
In-Reply-To: <114168.patch.96876f1e9abe@nixpkgs.nixlore.dev>
References: <114168@nixpkgs.nixlore.dev> <114168.patch.96876f1e9abe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114168#discussion_r581412481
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

Please replace with fetchpatch in patches using this url https://github.com/IoLanguage/io/commit/6d9cdf57b54046a3470f8059618c92bf2f913183.patch
also see: https://github.com/IoLanguage/io/pull/445
