From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jimtcl: Fix cross compilation and allow disable of SDL
Date: Sun, 24 Sep 2023 15:25:50 +0000
Message-ID: <253638.rc1335203757@nixpkgs.nixlore.dev>
In-Reply-To: <253638.patch.48926aa490da@nixpkgs.nixlore.dev>
References: <253638@nixpkgs.nixlore.dev> <253638.patch.48926aa490da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253638#discussion_r1335203757
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/jimtcl/default.nix b/pkgs/development/interpreters/jimtcl/default.nix
> @@ -27,15 +30,18 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [
>      pkg-config
>      asciidoc
> +  ] ++ lib.optional (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
> +    tcl

Let's make this unconditional as previously agreed
