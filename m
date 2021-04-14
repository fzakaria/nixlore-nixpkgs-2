From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] astc-encoder: init at 2.5
Date: Wed, 14 Apr 2021 19:16:37 +0000
Message-ID: <119018.rc613523261@nixpkgs.nixlore.dev>
In-Reply-To: <119018.patch.d94462e97be8@nixpkgs.nixlore.dev>
References: <119018@nixpkgs.nixlore.dev> <119018.patch.d94462e97be8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119018#discussion_r613523261
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/astc-encoder/default.nix b/pkgs/tools/graphics/astc-encoder/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  postInstall = ''
> +    mv $out/astcenc $out/bin;
> +    ln -s $out/bin/astcenc-none $out/bin/astcenc;
> +  '' + lib.optionalString stdenv.hostPlatform.isx86_64 ''
> +    ln -sf $out/bin/astcenc-sse2 $out/bin/astcenc;
> +  '';
> +
> +  outputs = [ "out" ];

```suggestion
```
