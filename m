From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hugegraph: init at 1.0.0
Date: Fri, 12 May 2023 09:54:51 +0000
Message-ID: <200756.rc1192164435@nixpkgs.nixlore.dev>
In-Reply-To: <200756.patch.70ccb12d96fd@nixpkgs.nixlore.dev>
References: <200756@nixpkgs.nixlore.dev> <200756.patch.70ccb12d96fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200756#discussion_r1192164435
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24880,6 +24882,11 @@ with pkgs;
>  
>    https-dns-proxy = callPackage ../servers/dns/https-dns-proxy { };
>  
> +  hugegraph-unwrapped = callPackage ../servers/nosql/hugegraph/unwrapped.nix { };
> +  hugegraph = callPackage ../servers/nosql/hugegraph {
> +    inherit hugegraph-unwrapped;
> +  };

```suggestion
  hugegraph = callPackage ../servers/nosql/hugegraph { };
```
callPackage should add that by itself
