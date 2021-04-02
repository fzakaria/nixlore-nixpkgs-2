From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foo2zjs: 20180519 -> 20210116
Date: Fri, 02 Apr 2021 21:58:03 +0000
Message-ID: <118274.rc606442001@nixpkgs.nixlore.dev>
In-Reply-To: <118274.patch.75853f8564dd@nixpkgs.nixlore.dev>
References: <118274@nixpkgs.nixlore.dev> <118274.patch.75853f8564dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118274#discussion_r606442001
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/foo2zjs/default.nix b/pkgs/misc/drivers/foo2zjs/default.nix
> @@ -1,18 +1,21 @@
> [...]
>    };
>  
>    nativeBuildInputs = [ unzip ];
>    buildInputs = [ foomatic-filters bc ghostscript systemd vim ];
>  
>    patches = [ ./no-hardcode-fw.diff ];
>  
> +  enableParallelBuilding = true;

Hmm, it looks like it mostly works for `-j2` and `-j3`, but not above
