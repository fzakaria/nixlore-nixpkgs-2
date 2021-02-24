From: "alwinber" <alwinber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] io: 2015.11.11 -> 2017.09.06
Date: Wed, 24 Feb 2021 09:35:37 +0000
Message-ID: <114168.rc581801770@nixpkgs.nixlore.dev>
In-Reply-To: <114168.rc581412481@nixpkgs.nixlore.dev>
References: <114168@nixpkgs.nixlore.dev> <114168.rc581412481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114168#discussion_r581801770
X-GitHub-Login: alwinber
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

That patch did not fix the Issue.  
To wrap things up i am fetching my own patch https://github.com/alwinber/io/commit/e977b374eea77f9d5632463ca688b1e1f5b03f82.patch
It is based on this comment https://github.com/IoLanguage/io/pull/445#discussion_r581458969
I did not want to create a duplicate PR upstream.
