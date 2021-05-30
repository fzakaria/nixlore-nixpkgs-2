From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce Arcan
Date: Sun, 30 May 2021 17:19:13 +0000
Message-ID: <123287.rc642104543@nixpkgs.nixlore.dev>
In-Reply-To: <123287.patch.97f534609018@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev> <123287.patch.97f534609018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287#discussion_r642104543
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/pipeworld/default.nix b/pkgs/applications/window-managers/pipeworld/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    mkdir -p $out/share/${pname}
> +    mkdir -p $out/share/applications
> +
> +    # Copy appl's source
> +    cp -r ./${applRoot}/* $out/share/${pname}/
> +
> +    # Add command
> +    echo "#!${bash}/bin/bash

Instead of hardcoding bash this way, change all references to `runtimeShell`. Example:

```suggestion
    echo "#!${runtimeShell}
```
