From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hadoop: package rewrite and module improvements
Date: Fri, 22 Oct 2021 11:27:36 +0000
Message-ID: <141143.rc734457491@nixpkgs.nixlore.dev>
In-Reply-To: <141143.patch.bf845918d2be@nixpkgs.nixlore.dev>
References: <141143@nixpkgs.nixlore.dev> <141143.patch.bf845918d2be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141143#discussion_r734457491
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13102,15 +13102,13 @@ with pkgs;
> [...]
> -  hadoop = hadoop_2_7;
> +  inherit (callPackages ../applications/networking/cluster/hadoop { })
> +    hadoop_3_3
> +    hadoop_3_2
> +    hadoop_2_10;
> +  hadoop3 = hadoop_3_3;
> +  hadoop2 = hadoop_2_10;
> +  hadoop = hadoop3;

```suggestion
    hadoop_3_3
    hadoop_3_2
    hadoop_2;
  hadoop3 = hadoop_3_3;
  hadoop = hadoop3;
```
