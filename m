From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whois: fix build with Clang
Date: Fri, 13 Oct 2023 06:55:59 +0000
Message-ID: <260791.rc1357841094@nixpkgs.nixlore.dev>
In-Reply-To: <260791.patch.f9114acb1794@nixpkgs.nixlore.dev>
References: <260791@nixpkgs.nixlore.dev> <260791.patch.f9114acb1794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260791#discussion_r1357841094
X-GitHub-Login: kirillrdy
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

since it's one liner, is it possible to convert to `substituteInplace` ?
