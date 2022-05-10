From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 29.4.6 -> 31.0.0
Date: Tue, 10 May 2022 20:46:39 +0000
Message-ID: <172384.rc869666168@nixpkgs.nixlore.dev>
In-Reply-To: <172384.patch.0ae3ed37c198@nixpkgs.nixlore.dev>
References: <172384@nixpkgs.nixlore.dev> <172384.patch.0ae3ed37c198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172384#discussion_r869666168
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/palemoon/default.nix b/pkgs/applications/networking/browsers/palemoon/default.nix
> @@ -39,19 +39,21 @@
>  # https://developer.palemoon.org/build/linux/
>  assert stdenv.cc.isGNU;
>  assert with lib.strings; (
> -  versionAtLeast stdenv.cc.version "4.9"
> -  && !hasPrefix "6" stdenv.cc.version
> -  && versionOlder stdenv.cc.version "11"
> +  versionAtLeast stdenv.cc.version "7.1"
> +  && versionOlder stdenv.cc.version "12"

Based on updated GCC compat matrix.

![Bildschirmfoto von 2022-05-10 22-42-24](https://user-images.githubusercontent.com/23431373/167718375-29afdf7c-24d9-47da-b990-ff7162f776a3.png)

11.x (our current default) is marked experimental, but deviating from the normal stdenv may or may not have been a cause for broken GL support on my end in the past… I didn't have the hardware to test at the time, maybe if I have more time some day I'll try to test this again.
