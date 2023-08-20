From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] get_iplayer: bugfix
Date: Sun, 20 Aug 2023 07:04:06 +0000
Message-ID: <250246.rc1299317375@nixpkgs.nixlore.dev>
In-Reply-To: <250246.patch.1078d765f989@nixpkgs.nixlore.dev>
References: <250246@nixpkgs.nixlore.dev> <250246.patch.1078d765f989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250246#discussion_r1299317375
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/get_iplayer/default.nix b/pkgs/applications/misc/get_iplayer/default.nix
> @@ -22,11 +22,14 @@ perlPackages.buildPerlPackage rec {
> [...]
> +    runHook preInstall
>      mkdir -p $out/bin $out/share/man/man1
>      cp get_iplayer $out/bin
>      wrapProgram $out/bin/get_iplayer --suffix PATH : ${lib.makeBinPath [ atomicparsley ffmpeg flvstreamer rtmpdump ]} --prefix PERL5LIB : $PERL5LIB
>      cp get_iplayer.1 $out/share/man/man1
> +    runHook postInstall
>    '';
> +

This could be a seperate commit with subject "get_iplayer: Fix: Add missing runHook calls"
