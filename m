From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 3.5.1 -> 3.6.0
Date: Mon, 09 Jan 2023 17:01:07 +0000
Message-ID: <209564.rc1064867857@nixpkgs.nixlore.dev>
In-Reply-To: <209564.rc1064708914@nixpkgs.nixlore.dev>
References: <209564@nixpkgs.nixlore.dev> <209564.rc1064708914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209564#discussion_r1064867857
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -145,7 +145,7 @@ let
>        # --version`), as well as the local documentation for all builtins (and
>        # maybe other things).
>        url = "https://github.com/fish-shell/fish-shell/releases/download/${version}/${pname}-${version}.tar.xz";
> -      sha256 = "sha256-ptRbPcWkXdMXcuf439/sq8BjmG6PZ9YL18pgzIHbaSg=";
> +      hash = "sha512-oR6nYa2s4C73+IsliTMoAFzvB/ktNi+8eUVA3KJunPyXCHjQMSyuvRnWRIPp88PiStbCffziZNF3+T1lx+9plg==";

I have a small script that does `nix-prefetch-url --type sha512 https://... | xargs nix hash to-sri --type sha512`.

It's mostly force of habit from Arch Linux. They prefer the strongest hash: blake2 > sha512 > sha384 > sha256 > sha1 > md5 > crc32. I didn't find any documentation for nixpkgs, so I kept the same habit.
