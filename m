From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whois: fix build with Clang
Date: Fri, 13 Oct 2023 12:36:55 +0000
Message-ID: <260791.rc1358202990@nixpkgs.nixlore.dev>
In-Reply-To: <260791.rc1357841094@nixpkgs.nixlore.dev>
References: <260791@nixpkgs.nixlore.dev> <260791.rc1357841094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260791#discussion_r1358202990
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/whois/clang.patch b/pkgs/tools/networking/whois/clang.patch
> @@ -0,0 +1,11 @@
> +--- a/utils.h
> ++++ b/utils.h
> +@@ -15,7 +15,7 @@
> + #endif
> + 
> + /* Portability macros */
> +-#ifdef __GNUC__
> ++#if defined __GNUC__ && ! defined __clang__

Personally I prefer patches for changes like this since they’re more obvious and break more obviously.
