From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryzenadj: init at 0.8.2
Date: Fri, 04 Jun 2021 17:57:36 +0000
Message-ID: <125705.rc645754768@nixpkgs.nixlore.dev>
In-Reply-To: <125705.patch.c24962b17aef@nixpkgs.nixlore.dev>
References: <125705@nixpkgs.nixlore.dev> <125705.patch.c24962b17aef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125705#discussion_r645754768
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ryzenadj/default.nix b/pkgs/os-specific/linux/ryzenadj/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  nativeBuildInputs = [ pciutils cmake ];
> +
> +  installPhase = ''
> +    mkdir -p $out/{lib,bin}
> +
> +    cp libryzenadj.so $out/lib
> +    cp ryzenadj $out/bin

```suggestion
    install -D libryzenadj.so $out/lib
    install -D ryzenadj $out/bin
```
