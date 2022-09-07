From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpd: fix cross compilation
Date: Wed, 07 Sep 2022 23:40:08 +0000
Message-ID: <190170.rc965383663@nixpkgs.nixlore.dev>
In-Reply-To: <190170.patch.24e4500fcdf3@nixpkgs.nixlore.dev>
References: <190170@nixpkgs.nixlore.dev> <190170.patch.24e4500fcdf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190170#discussion_r965383663
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libid3tag/default.nix b/pkgs/development/libraries/libid3tag/default.nix
> @@ -12,7 +12,11 @@ stdenv.mkDerivation rec {
> [...]
>    setOutputFlags = false;
>  
> -  propagatedBuildInputs = [ zlib gperf ];
> +  strictDeps = true;
> +
> +  nativeBuildInputs = [ gperf_3_0 ];
> +
> +  buildInputs = [ zlib ];

IIUC this should be ok because zlib is in the RUNPATH

```
RUNPATH              /nix/store/dd1icwvgpp5ayh8gzpr1mjhwrrww24xc-zlib-aarch64-unknown-linux-gnu-1.2.12/lib:/nix/store/fkjwkg63nkg1xylj9syzqwlh441z8vms-glibc-aarch64-unknown-linux-gnu-2.35-163/lib
```
