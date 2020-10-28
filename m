From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wrap neovim but without its configuration file
Date: Wed, 28 Oct 2020 12:42:58 +0000
Message-ID: <101265.rc513410838@nixpkgs.nixlore.dev>
In-Reply-To: <101265.patch.11781ab26ce5@nixpkgs.nixlore.dev>
References: <101265@nixpkgs.nixlore.dev> <101265.patch.11781ab26ce5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101265#discussion_r513410838
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
> @@ -0,0 +1,163 @@
> [...]
> +      ++ (if builtins.isList extraMakeWrapperArgs then extraMakeWrapperArgs
> +      else lib.warn "Passing a string as extraMakeWrapperArgs to the neovim wrapper is
> +        deprecated, please use a list instead")
> +      ;
> +  });
> +in
> +{
> +  inherit makeNeovimConfig;

This is the unstable part right? If you want to keep iterating on the interface for a bit, maybe the name & a comment should mention that.
