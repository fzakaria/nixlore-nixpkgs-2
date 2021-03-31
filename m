From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dockerTools: Implement merging of image tarballs
Date: Wed, 31 Mar 2021 01:41:53 +0000
Message-ID: <118018.rc604537439@nixpkgs.nixlore.dev>
In-Reply-To: <118018.patch.5caed960d36a@nixpkgs.nixlore.dev>
References: <118018@nixpkgs.nixlore.dev> <118018.patch.5caed960d36a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118018#discussion_r604537439
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/examples.nix b/pkgs/build-support/docker/examples.nix
> @@ -411,6 +411,10 @@ rec {
>      contents = pkgs.bashInteractive;
>    };
>  
> +  mergedBashAndRedis = pkgs.dockerTools.mergeImages [bash redis];
> +
> +  mergedBashNoTagAndRedis = pkgs.dockerTools.mergeImages [bashNoTag redis];

```suggestion
  mergedBashAndRedis = pkgs.dockerTools.mergeImages [ bash redis ];

  mergedBashNoTagAndRedis = pkgs.dockerTools.mergeImages [ bashNoTag redis ];
```
