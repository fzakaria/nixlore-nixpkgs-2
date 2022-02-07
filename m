From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediaelch: 2.8.12 -> 2.8.14
Date: Mon, 07 Feb 2022 00:08:24 +0000
Message-ID: <158355.rc800253356@nixpkgs.nixlore.dev>
In-Reply-To: <158355.patch.a0e52205352e@nixpkgs.nixlore.dev>
References: <158355@nixpkgs.nixlore.dev> <158355.patch.a0e52205352e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158355#discussion_r800253356
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mediaelch/default.nix b/pkgs/applications/misc/mediaelch/default.nix
> @@ -11,24 +11,29 @@
> [...]
>  
>    buildInputs = [ curl libmediainfo libzen ffmpeg qtbase qtdeclarative qtmultimedia qtsvg ];
>  
> +  qmakeFlags = [
> +    "USE_EXTERN_QUAZIP=${quazip}/include/quazip5"
> +  ];
> +
>    prePatch = ''

```suggestion
  postPatch = ''
```
or patches would break
