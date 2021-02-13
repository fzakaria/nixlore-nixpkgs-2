From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zsjed: init at 0.3
Date: Sat, 13 Feb 2021 02:21:06 +0000
Message-ID: <112959.rc575605954@nixpkgs.nixlore.dev>
In-Reply-To: <112959.patch.5c7ce3a67979@nixpkgs.nixlore.dev>
References: <112959@nixpkgs.nixlore.dev> <112959.patch.5c7ce3a67979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112959#discussion_r575605954
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zsjed/default.nix b/pkgs/tools/misc/zsjed/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  # can't check because all tools return retcode 1 by default
> +  doCheck = false;
> +  enableParallelBuilding = true;
> +
> +  # the Makefile does not work for this, as it assumes the wrong prefix
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    install -t $out/bin zsjed-collect zsjed-clear zsjed-spread zsjed-mkls

```suggestion
    install -tD $out/bin zsjed-collect zsjed-clear zsjed-spread zsjed-mkls
```
