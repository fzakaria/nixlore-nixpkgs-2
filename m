From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mepo: init at 0.2
Date: Thu, 13 Jan 2022 14:04:07 +0000
Message-ID: <154857.rc783986354@nixpkgs.nixlore.dev>
In-Reply-To: <154857.patch.b1c6a1d42bfd@nixpkgs.nixlore.dev>
References: <154857@nixpkgs.nixlore.dev> <154857.patch.b1c6a1d42bfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154857#discussion_r783986354
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mepo/default.nix b/pkgs/applications/misc/mepo/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config zig ];
> +
> +  buildInputs = [ curl SDL2 SDL2_image SDL2_ttf ];
> +
> +  buildPhase = ''
> +    export HOME=$TMPDIR
> +    zig build -Drelease-safe=true -Dcpu=baseline

Same goes for all the other phases please

```suggestion
    runHook preBuild
    
    export HOME=$TMPDIR
    zig build -Drelease-safe=true -Dcpu=baseline
    
    runHook postBuild
```
