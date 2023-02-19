From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanotts: fix dependency on alsa-plugins
Date: Sun, 19 Feb 2023 04:34:42 +0000
Message-ID: <204727.rc1111148317@nixpkgs.nixlore.dev>
In-Reply-To: <204727.patch.1ed5cc0d4856@nixpkgs.nixlore.dev>
References: <204727@nixpkgs.nixlore.dev> <204727.patch.1ed5cc0d4856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204727#discussion_r1111148317
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/nanotts/default.nix b/pkgs/tools/audio/nanotts/default.nix
> @@ -12,8 +12,8 @@ stdenv.mkDerivation {
>    };
>  
>    strictDeps = true;
> -  nativeBuildInputs = [ autoconf automake libtool ];
> -  buildInputs = [ popt alsa-lib ];
> +  nativeBuildInputs = [ autoconf automake libtool makeWrapper ];
> +  buildInputs = [ popt alsa-lib alsa-plugins ];

It's not necessary to have this in buildInputs for the wrapper

```suggestion
  buildInputs = [ popt alsa-lib ];
```
