From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] comic-mono: init at 2020-12-28
Date: Sun, 28 Nov 2021 21:44:53 +0000
Message-ID: <147773.rc757955370@nixpkgs.nixlore.dev>
In-Reply-To: <147773.patch.9f227ab554aa@nixpkgs.nixlore.dev>
References: <147773@nixpkgs.nixlore.dev> <147773.patch.9f227ab554aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147773#discussion_r757955370
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/comic-mono/default.nix b/pkgs/data/fonts/comic-mono/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  rev = "9a96d04cdd2919964169192e7d9de5012ef66de4";
> +
> +  postFetch = ''
> +    mkdir -p $out/share/fonts
> +    tar -z -f $downloadedFile --wildcards -x \*.ttf --one-top-level=$out/share/fonts
> +
> +    mkdir -p $out/etc/fonts/conf.d
> +    cp ${./comic-mono-weight.conf} $out/etc/fonts/conf.d/30-comic-mono.conf

${} already copies it in the store, so we can link to save a few extra bytes

```suggestion
    ln -s ${./comic-mono-weight.conf} $out/etc/fonts/conf.d/30-comic-mono.conf
```
