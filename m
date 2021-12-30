From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CockroachDB: 20.1.8 -> {20.2.18, 21.1.13, 21.2.4}
Date: Thu, 30 Dec 2021 18:18:56 +0000
Message-ID: <152626.rc776826908@nixpkgs.nixlore.dev>
In-Reply-To: <152626.patch.fa98fa2fbd68@nixpkgs.nixlore.dev>
References: <152626@nixpkgs.nixlore.dev> <152626.patch.fa98fa2fbd68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152626#discussion_r776826908
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22076,7 +22076,10 @@ with pkgs;
>  
>    cpustat = callPackage ../os-specific/linux/cpustat { };
>  
> -  cockroachdb = callPackage ../servers/sql/cockroachdb { };
> +  inherit (import ../servers/sql/cockroachdb pkgs)

```suggestion
  inherit (callPackage ../servers/sql/cockroachdb pkgs { })
```

See https://github.com/NixOS/nixpkgs/pull/152626/files#r776826761 for the corresponding change.
