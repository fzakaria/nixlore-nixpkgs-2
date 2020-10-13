From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebp: 1.0.3 -> 1.1.0
Date: Tue, 13 Oct 2020 15:27:51 +0000
Message-ID: <100208.rc504046330@nixpkgs.nixlore.dev>
In-Reply-To: <100208.patch.b02b2aa59e85@nixpkgs.nixlore.dev>
References: <100208@nixpkgs.nixlore.dev> <100208.patch.b02b2aa59e85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100208#discussion_r504046330
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libwebp/default.nix b/pkgs/development/libraries/libwebp/default.nix
> @@ -50,6 +55,7 @@ stdenv.mkDerivation rec {
>      (mkFlag libwebpdecoderSupport "libwebpdecoder")
>    ];
>  
> +  nativeBuildInputs = [ autoconf automake libtool ];

```suggestion
  nativeBuildInputs = [ autoreconfHook libtool ];
```

Then you can remove the preConfigure hook.
