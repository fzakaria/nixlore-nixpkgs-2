From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitaly: fix libgit2 dependency
Date: Mon, 08 Nov 2021 12:20:03 +0000
Message-ID: <144851.rc744670922@nixpkgs.nixlore.dev>
In-Reply-To: <144851.rc744316871@nixpkgs.nixlore.dev>
References: <144851@nixpkgs.nixlore.dev> <144851.rc744316871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144851#discussion_r744670922
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16305,6 +16305,16 @@ with pkgs;
>      ];
>    });
>  
> +  libgit2_1_1 = libgit2.overrideAttrs (oldAttrs: rec {

Can confirm that turbogit works with the override:
```
turbogit = callPackage ../development/tools/turbogit {
  # git2go only supports v1.1.x
  libgit2 = libgit2_1_1;
};
```
