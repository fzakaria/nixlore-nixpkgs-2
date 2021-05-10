From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aegisub: fix x86_64-linux build
Date: Mon, 10 May 2021 07:46:17 +0000
Message-ID: <122414.rc629118180@nixpkgs.nixlore.dev>
In-Reply-To: <122414.patch.5f30bb2484de@nixpkgs.nixlore.dev>
References: <122414@nixpkgs.nixlore.dev> <122414.patch.5f30bb2484de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122414#discussion_r629118180
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/aegisub/default.nix b/pkgs/applications/video/aegisub/default.nix
> @@ -113,6 +127,10 @@ stdenv.mkDerivation rec {
>      "relro"
>    ];
>  
> +  postPatch = ''
> +    sed -i 's/-Wno-c++11-narrowing/-Wno-narrowing/' {configure.ac,src/Makefile}

Why not the following?

```suggestion
    sed -i 's/-Wno-c++11-narrowing/-Wno-narrowing/' configure.ac src/Makefile
```
