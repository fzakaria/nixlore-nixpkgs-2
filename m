From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add SerenityOS as target
Date: Sun, 29 Jan 2023 19:33:18 +0000
Message-ID: <186484.rc1090040021@nixpkgs.nixlore.dev>
In-Reply-To: <186484.patch.495b1c0110c9@nixpkgs.nixlore.dev>
References: <186484@nixpkgs.nixlore.dev> <186484.patch.495b1c0110c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186484#discussion_r1090040021
X-GitHub-Login: alyssais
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

Serenity's Ports directory seems to have copies of this same patch for just about every package using libtool, which worries me. Are we going to need to do that? Why not fix libtool/autoconf/whatever?
