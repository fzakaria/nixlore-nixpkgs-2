From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitx-bin: init at 0.23
Date: Thu, 14 Sep 2023 12:14:03 +0000
Message-ID: <225130.rc1325857272@nixpkgs.nixlore.dev>
In-Reply-To: <225130.patch.bd50ca96fe72@nixpkgs.nixlore.dev>
References: <225130@nixpkgs.nixlore.dev> <225130.patch.bd50ca96fe72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225130#discussion_r1325857272
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/gitx-bin/default.nix b/pkgs/os-specific/darwin/gitx-bin/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "The best fork of the best lightweight, visual git client for macOS.";
> +    homepage = "https://gitx.github.io";
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ yamashitax ];
> +    platforms = platforms.darwin;

It would be nice if you could add these meta attributes:

```
hydraPlatforms = [];
sourceProvenance = with sourceTypes; [ binaryNativeCode ];
```

The former keeps Hydra from spending time on building and caching a binary. The latter is useful for those who want insights into where software comes from.
