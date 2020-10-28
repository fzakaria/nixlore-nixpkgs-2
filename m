From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wrap neovim but without its configuration file
Date: Wed, 28 Oct 2020 13:27:50 +0000
Message-ID: <101265.rc513440813@nixpkgs.nixlore.dev>
In-Reply-To: <101265.rc513411320@nixpkgs.nixlore.dev>
References: <101265@nixpkgs.nixlore.dev> <101265.rc513411320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101265#discussion_r513440813
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23912,15 +23912,16 @@ in
>  
>    vimpc = callPackage ../applications/audio/vimpc { };
>  
> -  wrapNeovim = callPackage ../applications/editors/neovim/wrapper.nix { };
> -
> +  wrapNeovimUnstable = callPackage ../applications/editors/neovim/wrapper.nix { };

I've added the following comment:
```
 # this is a lower-level alternative to wrapNeovim conceived to handle
+  # more usecases when wrapping neovim. The interface is being actively worked on
+  # so expect breakage. use wrapNeovim instead if you want a stable alternative
```
