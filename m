From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hmcl-bin: init at 3.5.3.227
Date: Fri, 04 Nov 2022 00:12:17 +0000
Message-ID: <193920.rc1013501732@nixpkgs.nixlore.dev>
In-Reply-To: <193920.patch.5a982f0a8cfa@nixpkgs.nixlore.dev>
References: <193920@nixpkgs.nixlore.dev> <193920.patch.5a982f0a8cfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193920#discussion_r1013501732
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hmcl-bin/default.nix b/pkgs/games/hmcl-bin/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +      libpulseaudio
> +      wayland
> +      alsa-lib
> +    ]);
> +  in ''
> +    runHook preInstall
> +    mkdir -p $out/{bin,lib/hmcl-bin}
> +    cp $src $out/lib/hmcl-bin/hmcl-bin.jar

```suggestion
    ln -s $src $out/lib/hmcl-bin/hmcl-bin.jar
```
save some IO
