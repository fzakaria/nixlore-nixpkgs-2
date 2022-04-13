From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unigine-sanctuary: init at 2.3
Date: Wed, 13 Apr 2022 09:24:11 +0000
Message-ID: <168455.rc849272411@nixpkgs.nixlore.dev>
In-Reply-To: <168455.patch.b0fd9be8a6d1@nixpkgs.nixlore.dev>
References: <168455@nixpkgs.nixlore.dev> <168455.patch.b0fd9be8a6d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168455#discussion_r849272411
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/unigine-sanctuary/default.nix b/pkgs/applications/graphics/unigine-sanctuary/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +    install -D -m 0755 $name/bin/libUnigine_x86.so $out/lib/unigine/sanctuary/bin/libUnigine_x86.so
> +    install -D -m 0755 $name/bin/Sanctuary $out/lib/unigine/sanctuary/bin/Sanctuary
> +    install -D -m 0755 $name/1024x768_windowed.sh $out/bin/Sanctuary
> +
> +    cp -R $name/data $out/lib/unigine/sanctuary
> +
> +    wrapProgram $out/bin/Sanctuary \
> +      --prefix LD_LIBRARY_PATH : $libPath:$out/lib/unigine/sanctuary/bin \

```suggestion
      --prefix LD_LIBRARY_PATH : ${libPath}:$out/lib/unigine/sanctuary/bin \
```
