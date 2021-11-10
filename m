From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] powershell: 7.1.4 -> 7.2.0
Date: Wed, 10 Nov 2021 17:12:17 +0000
Message-ID: <145207.rc746807637@nixpkgs.nixlore.dev>
In-Reply-To: <145207.rc745963598@nixpkgs.nixlore.dev>
References: <145207@nixpkgs.nixlore.dev> <145207.rc745963598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145207#discussion_r746807637
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/powershell/default.nix b/pkgs/shells/powershell/default.nix
> @@ -49,10 +50,6 @@ stdenv.mkDerivation rec {
>    '' + lib.optionalString (!stdenv.isDarwin && !stdenv.isAarch64) ''
>      patchelf --replace-needed libcrypto${ext}.1.0.0 libcrypto${ext}.1.1 $pslibs/libmi.so
>      patchelf --replace-needed libssl${ext}.1.0.0 libssl${ext}.1.1 $pslibs/libmi.so
> -  '' + lib.optionalString (!stdenv.isDarwin) ''
> -    # Remove liblttng-ust from dependencies once
> -    # https://github.com/PowerShell/PowerShell/pull/14688 is in a release
> -    patchelf --replace-needed liblttng-ust${ext}.0 liblttng-ust${ext}.1 $pslibs/libcoreclrtraceptprovider.so

Yeah, I was misled by the comment. I will fix this up.
