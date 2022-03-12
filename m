From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sipp: 3.6.0 -> 3.6.1
Date: Sat, 12 Mar 2022 11:22:21 +0000
Message-ID: <163612.rc825287033@nixpkgs.nixlore.dev>
In-Reply-To: <163612.patch.c16653f880db@nixpkgs.nixlore.dev>
References: <163612@nixpkgs.nixlore.dev> <163612.patch.c16653f880db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163612#discussion_r825287033
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/sipp/default.nix b/pkgs/development/tools/misc/sipp/default.nix
> @@ -1,29 +1,30 @@
> [...]
> +      "https://github.com/SIPp/${pname}/releases/download/v${version}/${pname}-${version}.tar.gz";
> +    sha256 = "sha256-alYOg6/5gvMx3byt+zvVMMWJbNW3V91utoITPMhg7LE=";
>    };
>  
> -  postPatch = ''
> -    sed -i "s@pcap/\(.*\).pcap@$out/share/pcap/\1.pcap@g" src/scenario.cpp
> +  configurePhase = ''
> +    cmake . -DUSE_GSL=1 -DUSE_PCAP=1 -DUSE_SSL=1 -DUSE_SCTP=0

Pass `cmake` via `nativeBuildInputs` and set these options via `cmakeFlags` instead.
