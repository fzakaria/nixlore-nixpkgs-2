From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] JabRef: build from source
Date: Thu, 14 Jul 2022 17:54:39 +0000
Message-ID: <162593.rc921429059@nixpkgs.nixlore.dev>
In-Reply-To: <162593.patch.2df7e1869949@nixpkgs.nixlore.dev>
References: <162593@nixpkgs.nixlore.dev> <162593.patch.2df7e1869949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162593#discussion_r921429059
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/jabref/default.nix b/pkgs/applications/office/jabref/default.nix
> @@ -1,74 +1,143 @@
> [...]
> +    sed -i -e "s|/opt/jabref|$out|" $out/lib/mozilla/native-messaging-hosts/org.jabref.jabref.json
>  
> -    for f in $out/lib/runtime/lib/*.so; do
> -      patchelf \
> -        --set-rpath "${systemLibPaths}:$out/lib/runtime/lib:$out/lib/runtime/lib/server" $f
> -    done
> +    # Resources in the jar can't be found, workaround copied from AUR
> +    cp -r build/resources $out/share/java/${pname}

```suggestion
    cp -r build/resources $out/share/java/jabref
```
