From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: 3.6.2 -> 4.0.1
Date: Sun, 05 Feb 2023 09:59:13 +0000
Message-ID: <206559.rc1096655843@nixpkgs.nixlore.dev>
In-Reply-To: <206559.rc1096528113@nixpkgs.nixlore.dev>
References: <206559@nixpkgs.nixlore.dev> <206559.rc1096528113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206559#discussion_r1096655843
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -412,7 +412,9 @@ in {
>    mpv = handleTest ./mpv.nix {};
>    mtp = handleTest ./mtp.nix {};
>    mumble = handleTest ./mumble.nix {};
> -  musescore = handleTest ./musescore.nix {};
> +  # Fails on aarch64-linux at the PDF creation step - need to debug this on an
> +  # aarch64 machine..
> +  musescore = handleTestOn ["x86_64-linux"] ./musescore.nix {};

If I understand correctly, according to this file:

https://github.com/NixOS/nixpkgs/blob/31968e86eddf260716458ee9ede65691f6e1987f/nixos/release.nix#L5-L27

only `{x86_64,aarch64}-linux` tests are performed on Hydra, meaning that the current exclusion with `handleTestOn` should be OK.
