From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] rt: 4.4.4 -> 5.0.1
Date: Tue, 27 Apr 2021 21:25:53 +0000
Message-ID: <120926.rc621612290@nixpkgs.nixlore.dev>
In-Reply-To: <120926.rc621569573@nixpkgs.nixlore.dev>
References: <120926@nixpkgs.nixlore.dev> <120926.rc621569573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120926#discussion_r621612290
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/rt/default.nix b/pkgs/servers/rt/default.nix
> @@ -82,18 +136,27 @@ stdenv.mkDerivation rec {
>      "--enable-graphviz"
>      "--enable-gd"
>      "--enable-gpg"
> -    "--with-db-type=SQLite"
> +    "--enable-smime"
> +    "--with-db-type=Pg"

Hm. I'd be surprised if anyone is actually using this from nixpkgs right now. I see you fixed the build in 3e50e26e7d4c269bbbb33ce7f8b298b4b5477bca. It has broken since. Trying to run the build from that commit doesn't work either, because the `RT_SiteConfig.pm` isn't writable.
