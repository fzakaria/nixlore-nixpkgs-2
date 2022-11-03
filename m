From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-tools: 31.0.3p1 -> 33.0.3
Date: Thu, 03 Nov 2022 14:00:29 +0000
Message-ID: <196144.rc1012940916@nixpkgs.nixlore.dev>
In-Reply-To: <196144.rc1003646721@nixpkgs.nixlore.dev>
References: <196144@nixpkgs.nixlore.dev> <196144.rc1003646721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196144#discussion_r1012940916
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/android-tools/default.nix b/pkgs/tools/misc/android-tools/default.nix
> @@ -9,11 +9,11 @@ in
> [...]
>    pname = "android-tools";
> -  version = "31.0.3p1";
> +  version = "33.0.3";
>  
>    src = fetchurl {
>      url = "https://github.com/nmeum/android-tools/releases/download/${version}/android-tools-${version}.tar.xz";
> -    sha256 = "1f2svy381r798hjinrc2xiwz13gkkqxfill343zvv8jqkn8rzxhf";
> +    sha256 = "sha256-jOF02reB1d69Ke0PllciMfd3vuGbjvPBZ+M9PqdnC8U=";

Haha, thanks for that attitude. To further the learning:

`lib.fakeSha256` outputs `0000000000000000000000000000000000000000000000000000000000000000`.
`lib.fakeHash` outputs `sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=`.

That's why it would be strange to me to see `hash = lib.fakeSha256` or `sha256 = lib.fakeHash`.
It should be `sha256 = lib.fakeSha256` or `hash = lib.fakeHash`.
It's interesting that `sha256 = lib.fakeHash` works at all; I'm almost inclined to say that this usage should be technically disallowed (assertion error).

See the implementations of the `fakeHash` and `fakeSha256`:
https://cs.github.com/NixOS/nixpkgs/blob/a2a777538d971c6b01c6e54af89ddd6567c055e8/lib/deprecated.nix#L304
