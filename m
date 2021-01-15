From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] flutter/dart: remove non-stable versions and bump
Date: Fri, 15 Jan 2021 22:48:18 +0000
Message-ID: <109477.rc558631918@nixpkgs.nixlore.dev>
In-Reply-To: <109477.rc558619941@nixpkgs.nixlore.dev>
References: <109477@nixpkgs.nixlore.dev> <109477.rc558619941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109477#discussion_r558631918
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/dart/default.nix b/pkgs/development/interpreters/dart/default.nix
> @@ -1,87 +1,34 @@
> [...]
> -let
> -
> -  sources = let
> -
> +{ stdenv
> +, fetchurl
> +, unzip
> +, version ? "2.10.4"

I think it is worth it to keep it because it is quite common for the Dart is Nixpkgs to not match the Dart version you need it. It is just that almost everyone out there will need a specific version of Dart so we can't support just, like, the 2 or 3 most used versions.
