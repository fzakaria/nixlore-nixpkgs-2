From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freenet: build01494 -> 01497
Date: Tue, 14 Mar 2023 00:30:41 +0000
Message-ID: <207883.rc1134747627@nixpkgs.nixlore.dev>
In-Reply-To: <207883.patch.68cb767b94f7@nixpkgs.nixlore.dev>
References: <207883@nixpkgs.nixlore.dev> <207883.patch.68cb767b94f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207883#discussion_r1134747627
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/freenet/default.nix b/pkgs/applications/networking/p2p/freenet/default.nix
> @@ -1,61 +1,108 @@
> [...]
> +    install -Dm444 build/libs/freenet.jar $out/share/freenet/freenet.jar
> +    ln -s ${freenet_ext} $out/share/freenet/freenet-ext.jar
>      mkdir -p $out/bin
> -    install -Dm555 $src $out/bin/freenet
> -    ln -s ${freenet-jars}/share $out/share
> +    install -Dm555 ${wrapper} $out/bin/freenet
> +    substituteInPlace $out/bin/freenet \
> +              --subst-var-by outFreenet $out

```suggestion
      --subst-var-by outFreenet $out
```
