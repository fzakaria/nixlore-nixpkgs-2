From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libprom: init at 0.1.1
Date: Thu, 18 Jun 2020 22:41:52 +0000
Message-ID: <90706.rc442539851@nixpkgs.nixlore.dev>
In-Reply-To: <90706.patch.ca4ca3c2f2f7@nixpkgs.nixlore.dev>
References: <90706@nixpkgs.nixlore.dev> <90706.patch.ca4ca3c2f2f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90706#discussion_r442539851
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libprom/default.nix b/pkgs/development/libraries/libprom/default.nix
> @@ -0,0 +1,41 @@
> +{ gccStdenv
> +, fetchFromGitHub
> +, cmake
> +}:
> +let
> +  stdenv = gccStdenv; # So it builds on Mac

Sorry, I meant a comment explaining *why* this fixes building on darwin -- e.g. what goes wrong without it.

On Linux, `stdenv` is `gccStdenv`. While it's possible, I don't see why Darwin wouldn't be the same.
