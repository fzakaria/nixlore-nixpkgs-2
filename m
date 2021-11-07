From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitaly: fix libgit2 dependency
Date: Sun, 07 Nov 2021 21:11:19 +0000
Message-ID: <144851.rc744316871@nixpkgs.nixlore.dev>
In-Reply-To: <144851.patch.dfe107b23cbb@nixpkgs.nixlore.dev>
References: <144851@nixpkgs.nixlore.dev> <144851.patch.dfe107b23cbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144851#discussion_r744316871
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16305,6 +16305,16 @@ with pkgs;
>      ];
>    });
>  
> +  libgit2_1_1 = libgit2.overrideAttrs (oldAttrs: rec {

We should only create a top-level entry if many packages need that override. If only gitaly needs it, it can be done locally.
