From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] woeusb: 3.3.1 -> 5.1.0
Date: Sat, 22 May 2021 13:14:02 +0000
Message-ID: <123409.rc637402739@nixpkgs.nixlore.dev>
In-Reply-To: <123409.patch.b817777ed7f5@nixpkgs.nixlore.dev>
References: <123409@nixpkgs.nixlore.dev> <123409.patch.b817777ed7f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123409#discussion_r637402739
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/woeusb/default.nix b/pkgs/tools/misc/woeusb/default.nix
> @@ -1,45 +1,38 @@
> [...]
> -  postInstall = ''
> -    # don't write data into /
> -    substituteInPlace "$out/bin/woeusb" \
> -      --replace /media/ /run/woeusb/
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin $out/share/man/man1

```suggestion
```
