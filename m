From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add basic support for the ESP32
Date: Mon, 24 Aug 2020 16:52:08 +0000
Message-ID: <96131.rc475755953@nixpkgs.nixlore.dev>
In-Reply-To: <96131.patch.e73a0fab9d45@nixpkgs.nixlore.dev>
References: <96131@nixpkgs.nixlore.dev> <96131.patch.e73a0fab9d45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96131#discussion_r475755953
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/8/default.nix b/pkgs/development/compilers/gcc/8/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, targetPackages, fetchurl, fetchpatch, noSysDirs
> +{ stdenv, targetPackages, fetchurl, fetchFromGitHub, fetchpatch, noSysDirs

I'm not sure I like the idea of introducing all this very specific stuff in the generic gcc8 expression. At a glance, this looks to me like all these changes can be achieved using overrides? And in that case I think it would be better to have a separate expression file containing these overrides, and using the overridden version to define the stdenv for this platform.
