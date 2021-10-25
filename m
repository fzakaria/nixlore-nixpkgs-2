From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scala-cli: init at 0.0.7
Date: Mon, 25 Oct 2021 15:20:37 +0000
Message-ID: <142850.rc735709529@nixpkgs.nixlore.dev>
In-Reply-To: <142850.rc735602931@nixpkgs.nixlore.dev>
References: <142850@nixpkgs.nixlore.dev> <142850.rc735602931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142850#discussion_r735709529
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/scala-cli/default.nix b/pkgs/development/tools/build-managers/scala-cli/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +      fetchurl {
> +        url = "https://github.com/Virtuslab/scala-cli/releases/download/v${version}/${asset.asset}";
> +        sha256 = asset.sha256;
> +      };
> +
> +  unpackPhase = ''
> +    cat $src | gzip -d > scala-cli
> +  '';

I'm getting

```
do not know how to unpack source archive /private/tmp/nix-build-source.drv-0/scala-cli-x86_64-apple-darwin.gz
```

Is there some config I need to pass?
