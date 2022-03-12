From: "lockejan" <lockejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sipp: 3.6.0 -> 3.6.1
Date: Sat, 12 Mar 2022 12:26:26 +0000
Message-ID: <163612.rc825294174@nixpkgs.nixlore.dev>
In-Reply-To: <163612.rc825292744@nixpkgs.nixlore.dev>
References: <163612@nixpkgs.nixlore.dev> <163612.rc825292744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163612#discussion_r825294174
X-GitHub-Login: lockejan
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

Nice additions. Should I either incorporate those in my commit and add you as co-author or rather commit your suggestions from github? I'm new to this kind of workflow 😄🤷‍♂️
