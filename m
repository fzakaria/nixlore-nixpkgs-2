From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree: fix package
Date: Sat, 13 Nov 2021 18:26:10 +0000
Message-ID: <145738.rc748751057@nixpkgs.nixlore.dev>
In-Reply-To: <145738.rc748750684@nixpkgs.nixlore.dev>
References: <145738@nixpkgs.nixlore.dev> <145738.rc748750684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145738#discussion_r748751057
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/tree/default.nix b/pkgs/tools/system/tree/default.nix
> @@ -30,12 +30,12 @@ stdenv.mkDerivation rec {
>  
>    preConfigure = ''
>      sed -i Makefile -e 's|^OBJS=|OBJS=$(EXTRA_OBJS) |'
> +    makeFlags+=("CC=$CC")

uff, yes it should. I've expected it to fail if it's empty, but apparently it doesn't do that.
