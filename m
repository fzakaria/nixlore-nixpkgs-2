From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stellar-core: 17.0.0 -> 18.5.0
Date: Thu, 07 Apr 2022 23:08:03 +0000
Message-ID: <167749.rc845621952@nixpkgs.nixlore.dev>
In-Reply-To: <167749.patch.4ed91442a1d8@nixpkgs.nixlore.dev>
References: <167749@nixpkgs.nixlore.dev> <167749.patch.4ed91442a1d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167749#discussion_r845621952
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/stellar-core/default.nix b/pkgs/applications/blockchains/stellar-core/default.nix
> @@ -1,22 +1,24 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "1ngl8yjqb8xzhdwzlxzzxf14q2hgwy2ysb17sn5380rrn0jswin1";
> +    sha256 = "sha256-wEi22R4zb8d5CJV5eWb776Yob8B6Ok4FrbYI0SGM0H8=";
>      fetchSubmodules = true;
>    };
>  
> -  nativeBuildInputs = [ automake autoconf git libtool pkg-config ripgrep ];
> +  nativeBuildInputs = [ automake autoconf git libtool pkg-config ripgrep libunwind ];

this should preferably be

```suggestion
  nativeBuildInputs = [ autoreconfHook git pkg-config ripgrep libunwind ];
```

https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/stdenv.chapter.md#autoconf-setup-hook-autoconf
