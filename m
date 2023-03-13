From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigmod: init at 90
Date: Mon, 13 Mar 2023 22:23:16 +0000
Message-ID: <217229.rc1134676574@nixpkgs.nixlore.dev>
In-Reply-To: <217229@nixpkgs.nixlore.dev>
References: <217229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217229#discussion_r1134676574
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/zigmod/buildZigmodPackage.nix b/pkgs/development/tools/zigmod/buildZigmodPackage.nix
> @@ -0,0 +1,76 @@
> [...]
> +    tar -xf ${deps} -C $sourceRoot/${depsDir}
> +  '' + postUnpack;
> +
> +  preBuild = ''
> +    export XDG_CACHE_HOME="$(mktemp -d)"
> +  '';
> +
> +  buildPhase = buildPhase;

```suggestion
  inherit buildPhase;
```
