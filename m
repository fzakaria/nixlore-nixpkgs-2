From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collectd: support cross compile
Date: Fri, 06 May 2022 05:14:34 +0000
Message-ID: <171672.rc866495035@nixpkgs.nixlore.dev>
In-Reply-To: <171672.rc866262515@nixpkgs.nixlore.dev>
References: <171672@nixpkgs.nixlore.dev> <171672.rc866262515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171672#discussion_r866495035
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/collectd/default.nix b/pkgs/tools/system/collectd/default.nix
> @@ -36,7 +36,8 @@ stdenv.mkDerivation rec {
>    configureFlags = [
>      "--localstatedir=/var"
>      "--disable-werror"
> -  ] ++ plugins.configureFlags;
> +  ] ++ plugins.configureFlags
> +  ++ (lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [ "--with-fp-layout=nothing" ]);

You're right, removed the extra `( )`
