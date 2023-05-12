From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hugegraph: init at 1.0.0
Date: Fri, 12 May 2023 09:54:59 +0000
Message-ID: <200756.rc1192164579@nixpkgs.nixlore.dev>
In-Reply-To: <200756.patch.70ccb12d96fd@nixpkgs.nixlore.dev>
References: <200756@nixpkgs.nixlore.dev> <200756.patch.70ccb12d96fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200756#discussion_r1192164579
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24917,7 +24924,10 @@ with pkgs;
>  
>    janus-gateway = callPackage ../servers/janus-gateway { };
>  
> -  janusgraph = callPackage ../servers/nosql/janusgraph { };
> +  janusgraph-unwrapped = callPackage ../servers/nosql/janusgraph/unwrapped.nix { };
> +  janusgraph = callPackage ../servers/nosql/janusgraph {
> +    inherit janusgraph-unwrapped;
> +  };

```suggestion
  janusgraph = callPackage ../servers/nosql/janusgraph { };
```
