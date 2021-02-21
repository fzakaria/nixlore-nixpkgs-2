From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sweethome3d: run using the default jre
Date: Sun, 21 Feb 2021 18:32:42 +0000
Message-ID: <113914.rc579846375@nixpkgs.nixlore.dev>
In-Reply-To: <113914.patch.b47bb058b814@nixpkgs.nixlore.dev>
References: <113914@nixpkgs.nixlore.dev> <113914.patch.b47bb058b814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113914#discussion_r579846375
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24948,13 +24948,8 @@ in
> [...]
> -  })
> +  sweethome3d = recurseIntoAttrs (  (callPackage ../applications/misc/sweethome3d { })
>                                   // (callPackage ../applications/misc/sweethome3d/editors.nix {
> -                                      jre = jre8; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
> -                                      jdk = jdk8; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
>                                        sweethome3dApp = sweethome3d.application;
>                                      })
>                                   );

```suggestion
      sweethome3dApp = sweethome3d.application;
    }));
```
