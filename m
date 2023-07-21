From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] verilator & systemc: update & integration
Date: Fri, 21 Jul 2023 11:16:15 +0000
Message-ID: <244644.rc1270560807@nixpkgs.nixlore.dev>
In-Reply-To: <244644.patch.d0ad6448518a@nixpkgs.nixlore.dev>
References: <244644@nixpkgs.nixlore.dev> <244644.patch.d0ad6448518a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244644#discussion_r1270560807
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/systemc/default.nix b/pkgs/applications/science/electronics/systemc/default.nix
> @@ -1,18 +1,27 @@
> [...]
> +    sha256 = "0sj8wlkp68cjhmkd9c9lvm3lk3sckczpz7w9vby64inc1f9fnf0b";
>    };
>  
> +  enableParallelBuilding = true;
> +  buildInputs = [ ];
> +  nativeBuildInputs = [ autoconf automake libtool ];
> +
> +  preConfigure = "autoreconf -vi";

Or just use `autoreconfHook`?
