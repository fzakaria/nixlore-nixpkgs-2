From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add SerenityOS as target
Date: Fri, 07 Apr 2023 07:05:58 +0000
Message-ID: <186484.rc1160489171@nixpkgs.nixlore.dev>
In-Reply-To: <186484.rc1090040021@nixpkgs.nixlore.dev>
References: <186484@nixpkgs.nixlore.dev> <186484.rc1090040021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186484#discussion_r1160489171
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/12/default.nix b/pkgs/development/compilers/gcc/12/default.nix
> @@ -70,6 +70,10 @@ let majorVersion = "12";
>          sha256 = "sha256-omclLslGi/2yCV4pNBMaIpPDMW3tcz/RXdupbNbeOHA=";
>        })
>        ++ optional langD ../libphobos.patch
> +      ++ optionals (targetPlatform.libc == "serenitylibc") [
> +        ./serenity-support.patch
> +        ./serenity-libtool-enable-shared-library-support.patch

In my limited testing the libtool patch doesn't seem to be needed anymore? 🤔 Not sure what might have changed in serenity/autoconf/libtool/etc in the last few months, but definitely welcome if it really has resolved the issue for good!
