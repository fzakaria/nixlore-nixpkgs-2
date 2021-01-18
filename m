From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keyutils: fix build with llvm/clang
Date: Mon, 18 Jan 2021 18:56:34 +0000
Message-ID: <104930.rc559750316@nixpkgs.nixlore.dev>
In-Reply-To: <104930.patch.71abbfb0e867@nixpkgs.nixlore.dev>
References: <104930@nixpkgs.nixlore.dev> <104930.patch.71abbfb0e867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104930#discussion_r559750316
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/keyutils/default.nix b/pkgs/os-specific/linux/keyutils/default.nix
> @@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
>        sha256 = "0wnvbjfrbk7rghd032z684l7vk7mhy3bd41zvhkrhgp3cd5id0bm";
>      })
>      ./conf-symlink.patch
> -  ];
> +  ] ++ stdenv.lib.optionals (stdenv.cc.isClang) [ ./0001-Remove-unused-function-after_eq.patch ];

```suggestion
  ] ++ lib.optionals (stdenv.cc.isClang) [ ./0001-Remove-unused-function-after_eq.patch ];
```
