From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jami: init 20211005.2.251ac7d
Date: Tue, 19 Oct 2021 12:04:23 +0000
Message-ID: <141264.rc731791935@nixpkgs.nixlore.dev>
In-Reply-To: <141264.patch.6c7a6bf895f8@nixpkgs.nixlore.dev>
References: <141264@nixpkgs.nixlore.dev> <141264.patch.6c7a6bf895f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141264#discussion_r731791935
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/jami/daemon.nix b/pkgs/applications/networking/instant-messengers/jami/daemon.nix
> @@ -0,0 +1,120 @@
> [...]
> +      http-parser
> +    ];
> +
> +    doCheck = false; # The tests fail to compile due to missing headers.
> +
> +    enableParallelBuilding = true;
> +
> +    passthru.updateScript = ./update.sh;

So it'd be easier to test these individually.

```suggestion
    passthru = {
      updateScript = ./update.sh;
      ffmpeg = ffmpeg-jami;
      pjsip = pjsip-jami;
      opendht = opendht-jami;
    };
```
