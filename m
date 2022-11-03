From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonup-qt: init at 2.7.4
Date: Thu, 03 Nov 2022 16:28:50 +0000
Message-ID: <199294.rc1013139912@nixpkgs.nixlore.dev>
In-Reply-To: <199294.rc1012487912@nixpkgs.nixlore.dev>
References: <199294@nixpkgs.nixlore.dev> <199294.rc1012487912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199294#discussion_r1013139912
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/protonup-qt/default.nix b/pkgs/applications/misc/protonup-qt/default.nix
> @@ -0,0 +1,21 @@
> +{ appimageTools, fetchurl, lib }:
> +let
> +  pname = "protonup-qt-bin";
> +  version = "2.7.4";
> +in
> +appimageTools.wrapType2 rec {
> +  name = "protonup-qt";

It seems when using an appimage wrapper, `name` sets the name of the binary produced. Getting rid of the name variable will cause the binary to be called `protonup-qt-bin-2.7.4`.
