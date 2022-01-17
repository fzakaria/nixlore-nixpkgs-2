From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keyutils: fix build with llvm/clang
Date: Mon, 17 Jan 2022 09:00:11 +0000
Message-ID: <104930.rc785754830@nixpkgs.nixlore.dev>
In-Reply-To: <104930.rc785535802@nixpkgs.nixlore.dev>
References: <104930@nixpkgs.nixlore.dev> <104930.rc785535802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104930#discussion_r785754830
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/keyutils/default.nix b/pkgs/os-specific/linux/keyutils/default.nix
> @@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
>        sha256 = "0wnvbjfrbk7rghd032z684l7vk7mhy3bd41zvhkrhgp3cd5id0bm";
>      })
>      ./conf-symlink.patch
> -  ];
> +  ] ++ lib.optionals (stdenv.cc.isClang) [ ./0001-Remove-unused-function-after_eq.patch ];

I would not want to make make that call.
I can say that the patched package builds fine using both `gcc` and `clang` but that is about all the testing i have done `gcc` wise.
I never heard anything back from upstream either with regards to the patch I sent.
I'd be plus 0 on it, but if we decide to remove the `clang` switch I would include a comment explaining why the patch is needed, as a normal build using the standard `gcc` stdenv would be fine either way.
