From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] popsicle: init at unstable-2021-12-20
Date: Tue, 04 Jan 2022 01:40:25 +0000
Message-ID: <152856.rc777782157@nixpkgs.nixlore.dev>
In-Reply-To: <152856.patch.d2e6d89ba704@nixpkgs.nixlore.dev>
References: <152856@nixpkgs.nixlore.dev> <152856.patch.d2e6d89ba704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152856#discussion_r777782157
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/popsicle/default.nix b/pkgs/tools/misc/popsicle/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  makeFlags = [
> +    "PREFIX=${placeholder "out"}"
> +    "DESTDIR=${placeholder "out"}"
> +  ];
> +
> +  postInstall = ''
> +    mv $out/usr/local/* $out
> +    rm $out/usr  -rf

```suggestion
    rmdir $out/usr
```
