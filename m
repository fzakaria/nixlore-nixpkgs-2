From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sipp: 3.6.0 -> 3.6.1
Date: Sat, 12 Mar 2022 11:42:54 +0000
Message-ID: <163612.rc825289157@nixpkgs.nixlore.dev>
In-Reply-To: <163612.rc825287182@nixpkgs.nixlore.dev>
References: <163612@nixpkgs.nixlore.dev> <163612.rc825287182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163612#discussion_r825289157
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/sipp/default.nix b/pkgs/development/tools/misc/sipp/default.nix
> @@ -1,29 +1,30 @@
> [...]
> -    cp pcap/* $out/share/pcap
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mv sipp $out/bin
>    '';
>  
> -  buildInputs = [ncurses libpcap];
> +  buildInputs = [ ncurses libpcap cmake openssl git ];

You're not supposed to omit cmake, but instead put it into `nativeBuildInputs` as opposed to `buildInputs`.

I'm guessing that it uses `git describe` to find out a version number, but that is moot when using fetchurl anyway.
