From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trillian-im: init at 6.3.0.1
Date: Wed, 22 Jun 2022 02:48:10 +0000
Message-ID: <178514.rc903232472@nixpkgs.nixlore.dev>
In-Reply-To: <178514.patch.0efd060f08c3@nixpkgs.nixlore.dev>
References: <178514@nixpkgs.nixlore.dev> <178514.patch.0efd060f08c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178514#discussion_r903232472
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/trillian-im/default.nix b/pkgs/applications/networking/instant-messengers/trillian-im/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    mkdir -p $out
> +    dpkg -x $src $out
> +    cp -av $out/usr/* $out
> +    rm -rf $out/usr
> +
> +    rm $out/bin/trillian
> +    ln -s "$out/share/trillian/trillian" "$out/bin/trillian"
> +  '';

```suggestion
    runHook postInstall
  '';
```
