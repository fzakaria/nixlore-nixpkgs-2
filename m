From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiobookshelf: init module
Date: Tue, 25 Jul 2023 05:56:29 +0000
Message-ID: <245184.rc1273031263@nixpkgs.nixlore.dev>
In-Reply-To: <245184.patch.41cd030665cf@nixpkgs.nixlore.dev>
References: <245184@nixpkgs.nixlore.dev> <245184.patch.41cd030665cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245184#discussion_r1273031263
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/audiobookshelf/wrapper.nix b/pkgs/servers/audiobookshelf/wrapper.nix
> @@ -7,7 +7,7 @@
>      metadata=$(pwd)/metadata
>  
>      LONGOPTS=host:,port:,config:,metadata:,help
> -    args=$(getopt -l "$LONGOPTS" -o h -- "$@")
> +    args=$(${getopt}/bin/getopt -l "$LONGOPTS" -o h -- "$@")

Similarly, I think it's better to use the `util-linux` package here instead.
