From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] Misc static improvements (mainly ocaml and a regression linked to b0b5ef7286dca098f40f5075175105c3c0dfbe05)
Date: Mon, 09 Aug 2021 09:17:53 +0000
Message-ID: <133008.rc685034513@nixpkgs.nixlore.dev>
In-Reply-To: <133008.rc684923255@nixpkgs.nixlore.dev>
References: <133008@nixpkgs.nixlore.dev> <133008.rc684923255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133008#discussion_r685034513
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
> @@ -7,7 +7,7 @@
>  , gnutlsSupport ? false, gnutls ? null
>  , wolfsslSupport ? false, wolfssl ? null
>  , scpSupport ? zlibSupport && !stdenv.isSunOS && !stdenv.isCygwin, libssh2 ? null
> -, gssSupport ? with stdenv.hostPlatform; !(
> +, gssSupport ? with stdenv.hostPlatform; (

Before the change:
gss support is enabled when: on windows, or building a static library or cross compiling to darwin. Given the issues linked in comment, this looks backward to me.
