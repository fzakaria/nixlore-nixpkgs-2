From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-fonts: init at 0.7.0
Date: Sat, 12 Jun 2021 15:45:03 +0000
Message-ID: <126657.rc650405790@nixpkgs.nixlore.dev>
In-Reply-To: <126657.patch.80565f5b5ed0@nixpkgs.nixlore.dev>
References: <126657@nixpkgs.nixlore.dev> <126657.patch.80565f5b5ed0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126657#discussion_r650405790
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/open-fonts/default.nix b/pkgs/data/fonts/open-fonts/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  recursiveHash = true;
> +
> +  sha256 = "sha256-bSP9Flotoo3E5vRU3eKOUAPD2fmkWseWYWG4y0S07+4=";
> +
> +  postFetch = ''
> +    tar xf $downloadedFile
> +    mkdir -p $out/share/fonts/truetype
> +    install open-fonts/*.ttf $out/share/fonts/truetype

```suggestion
    install -D open-fonts/*.ttf $out/share/fonts/truetype
```
