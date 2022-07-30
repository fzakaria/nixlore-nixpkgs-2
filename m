From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-watcom-v2-unwrapped: unstable-2022-05-04 -> unstable-2022-05-25
Date: Sat, 30 Jul 2022 17:47:38 +0000
Message-ID: <174466.rc933862321@nixpkgs.nixlore.dev>
In-Reply-To: <174466.rc933359820@nixpkgs.nixlore.dev>
References: <174466@nixpkgs.nixlore.dev> <174466.rc933359820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174466#discussion_r933862321
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/open-watcom/v2.nix b/pkgs/development/compilers/open-watcom/v2.nix
> @@ -12,14 +12,14 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "open-watcom-v2";

Should I put the project name into a passthru attribute then so the wrapper can use it? Please suggest something better.

I know this way of doing it is ugly but FWIW this was basically taken from the FF derivation, where the unwrapped versions manually construct the name like that and the wrapper takes pname & version:
https://github.com/NixOS/nixpkgs/blob/6a894dc68d3fc16de7f52b235b2931a98c8e0b9b/pkgs/applications/networking/browsers/firefox/common.nix#L205
