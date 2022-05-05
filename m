From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collectd: support cross compile
Date: Thu, 05 May 2022 19:50:34 +0000
Message-ID: <171672.rc866262515@nixpkgs.nixlore.dev>
In-Reply-To: <171672.patch.578f540e4b5f@nixpkgs.nixlore.dev>
References: <171672@nixpkgs.nixlore.dev> <171672.patch.578f540e4b5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171672#discussion_r866262515
X-GitHub-Login: Mindavi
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

No need to enclose in `()`, I think
