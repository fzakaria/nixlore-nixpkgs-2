From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] visidata: 2.9.1 -> 2.10.2
Date: Wed, 30 Nov 2022 11:27:29 +0000
Message-ID: <203731.rc1035852735@nixpkgs.nixlore.dev>
In-Reply-To: <203731.rc1035848912@nixpkgs.nixlore.dev>
References: <203731@nixpkgs.nixlore.dev> <203731.rc1035848912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203731#discussion_r1035852735
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/visidata/default.nix b/pkgs/applications/misc/visidata/default.nix
> @@ -20,19 +20,22 @@
> [...]
>  , zstandard
>  , setuptools
> +, importlib-metadata
>  , git
>  , withPcap ? true, dpkt, dnslib
>  , withXclip ? stdenv.isLinux, xclip
> +, testers
> +, visidata

I was following https://nixos.org/manual/nixpkgs/unstable/#tester-testVersion . Looking at other instances of `testers.testVersion` , I do not see that `let self` construct.

Also, if you want to override this package, you would probably not care about this simplistic test, which just checks for the version output. This is mostly ( i think ) intended to aid automatic updates.
