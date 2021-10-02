From: "lasandell" <lasandell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] direwolf: fix build
Date: Sat, 02 Oct 2021 23:55:26 +0000
Message-ID: <140331.rc720744131@nixpkgs.nixlore.dev>
In-Reply-To: <140331.rc720741924@nixpkgs.nixlore.dev>
References: <140331@nixpkgs.nixlore.dev> <140331.rc720741924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140331#discussion_r720744131
X-GitHub-Login: lasandell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/direwolf/default.nix b/pkgs/applications/radio/direwolf/default.nix
> @@ -22,22 +22,23 @@ stdenv.mkDerivation rec {
> [...]
>      substituteInPlace src/symbols.c \
>        --replace /usr/share/direwolf/symbols-new.txt $out/share/direwolf/symbols-new.txt \
>        --replace /opt/local/share/direwolf/symbols-new.txt $out/share/direwolf/symbols-new.txt
>      substituteInPlace src/decode_aprs.c \
>        --replace /usr/share/direwolf/tocalls.txt $out/share/direwolf/tocalls.txt \
>        --replace /opt/local/share/direwolf/tocalls.txt $out/share/direwolf/tocalls.txt
>      substituteInPlace scripts/dwespeak.sh \
> +      --replace /bin/bash /bin/sh \

I just updated this to use `patchShebangs`, which I forgot was the canonical way to do this.
