From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thud: rename from go-thumbnailer, 0.1.0 -> 0.3.0
Date: Fri, 22 Sep 2023 12:20:55 +0000
Message-ID: <249224.rc1334306715@nixpkgs.nixlore.dev>
In-Reply-To: <249224.patch.cc166be63f47@nixpkgs.nixlore.dev>
References: <249224@nixpkgs.nixlore.dev> <249224.patch.cc166be63f47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249224#discussion_r1334306715
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thud/package.nix b/pkgs/by-name/th/thud/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    installShellFiles
> +  ];
> +
> +  postInstall = ''
> +    mkdir -p $out/share/thumbnailers
> +    substituteAll ${./thud.thumbnailer} $out/share/thumbnailers/thud.thumbnailer

I don't think we need to vendor `thud.thumbnailer`.

How about

```suggestion
    mkdir -p $out/share/thumbnailers
    substitute assets/thud.thumbnailer $out/share/thumbnailers/thud.thumbnailer \
      --replace "thud" "$out/bin/thud"
```

or

```suggestion
    install -Dm644 assets/thud.thumbnailer $out/share/thumbnailers/thud.thumbnailer
    substituteInPlace $out/share/thumbnailers/thud.thumbnailer --replace "thud" "$out/bin/thud"
```
