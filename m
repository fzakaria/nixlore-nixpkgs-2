From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentsdb: 2.4.0 -> 2.4.1
Date: Mon, 30 Jan 2023 15:29:13 +0000
Message-ID: <213485.rc1090779164@nixpkgs.nixlore.dev>
In-Reply-To: <213485.rc1090479085@nixpkgs.nixlore.dev>
References: <213485@nixpkgs.nixlore.dev> <213485.rc1090479085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213485#discussion_r1090779164
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/opentsdb/default.nix b/pkgs/tools/misc/opentsdb/default.nix
> @@ -1,34 +1,228 @@
> [...]
> +    makeWrapper
>    ];
>  
> -  nativeBuildInputs = [ makeWrapper autoconf automake ];
>    buildInputs = [ curl jdk nettools python3 git ];
>  
>    preConfigure = ''
> +    chmod +x build-aux/fetchdep.sh.in

Yes, `patchShebangs` only works with executable files.
