From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hg-git: 0.8.12 -> 0.9.0
Date: Tue, 26 Jan 2021 09:33:18 +0000
Message-ID: <110832.rc564368547@nixpkgs.nixlore.dev>
In-Reply-To: <110832.rc564316873@nixpkgs.nixlore.dev>
References: <110832@nixpkgs.nixlore.dev> <110832.rc564316873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110832#discussion_r564368547
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/mercurial/4.9.nix b/pkgs/applications/version-management/mercurial/4.9.nix
> @@ -10,7 +10,7 @@
>  }:
>  
>  let
> -  inherit (python2Packages) docutils hg-git dulwich python;
> +  inherit (python2Packages) docutils hg-git-0.8.2 dulwich python;

In all-packages like

```
mercurial = callPackage ../applications/version-management/mercurial/4.9.nix {
  hg-git = hg-git-0.8;                                                                                                                                  };
 ```

then you don't need to do anything in ``pkgs/applications/version-management/mercurial/4.9.nix``.
