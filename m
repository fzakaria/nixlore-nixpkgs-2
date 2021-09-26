From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: use libiconv on Darwin
Date: Sun, 26 Sep 2021 01:57:12 +0000
Message-ID: <137870.rc716123896@nixpkgs.nixlore.dev>
In-Reply-To: <137870.rc710488323@nixpkgs.nixlore.dev>
References: <137870@nixpkgs.nixlore.dev> <137870.rc710488323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137870#discussion_r716123896
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17759,6 +17759,7 @@ with pkgs;
>  
>    libxml2 = callPackage ../development/libraries/libxml2 {
>      python = python3;
> +    inherit (darwin) libiconv;

Hm, I'm a little confused; shouldn't `!stdenv.isLinux` imply `stdenv.hostPlatform.libc != "glibc"` in almost all cases to begin with? What's incorrect about the current `libiconv`/`libintl` definitions?
