From: "hrhino" <hrhino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] I8kutils: init at c993fb1da1bba5c2cd2860c1aa6c3916b4de77e4
Date: Sat, 21 Aug 2021 03:13:29 +0000
Message-ID: <132337.rc693294531@nixpkgs.nixlore.dev>
In-Reply-To: <132337.patch.3b9f05220bd6@nixpkgs.nixlore.dev>
References: <132337@nixpkgs.nixlore.dev> <132337.patch.3b9f05220bd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132337#discussion_r693294531
X-GitHub-Login: hrhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/i8kutils/default.nix b/pkgs/os-specific/linux/i8kutils/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    cp i8kctl $out/bin/i8kctl
> +    sed "s|I8KCTL=/usr/bin/i8kctl|I8KCTL=$out/bin/i8kctl|g" i8kfan > $out/bin/i8kfan
> +    sed "s|i8kfan       /usr/bin/i8kfan|i8kfan       $out/bin/i8kfan|g" i8kmon > $out/bin/i8kmon

```suggestion
    substitute ./i8kfan $out/bin/i8kfan --replace "/usr/bin/i8kctl" "$out/bin/i8kctl"
    substitute ./i8kmon $out/bin/i8kmon --replace "/usr/bin/i8kfan" "$out/bin/i8kfan"
```
