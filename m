From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mips64el support
Date: Thu, 03 Mar 2022 16:07:00 +0000
Message-ID: <161158.rc818810040@nixpkgs.nixlore.dev>
In-Reply-To: <161158.patch.8a1235f77511@nixpkgs.nixlore.dev>
References: <161158@nixpkgs.nixlore.dev> <161158.patch.8a1235f77511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161158#discussion_r818810040
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -246,6 +246,8 @@ let
>              gnueabihf = lib.systems.parse.abis.musleabihf;
>              musleabi = lib.systems.parse.abis.musleabi;
>              musleabihf = lib.systems.parse.abis.musleabihf;
> +            muslabin32 = lib.systems.parse.abis.muslabin32;
> +            muslabi64 = lib.systems.parse.abis.muslabi64;

If you had ` gnuabi64 = muslabi64` and friends, you will fix the issue.

The point of this bit here is to be an ideompotent glibc -> musl function. Having the musl entries ensures that it won't normalize `musl*` to `musl`, but there is still the `gnuXXX` -> `muslXXX` part to worry about! Sorry I forgot about that when I left the suggestion before.

This should fix the `pkgsStatic` issue you identified above.

(BTW, someone should eventually should pull this out put it in `lib/systems`, but that's a project for another PR.)
