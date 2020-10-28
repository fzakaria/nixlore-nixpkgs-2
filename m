From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wrap neovim but without its configuration file
Date: Wed, 28 Oct 2020 13:28:32 +0000
Message-ID: <101265.rc513441366@nixpkgs.nixlore.dev>
In-Reply-To: <101265.rc513410838@nixpkgs.nixlore.dev>
References: <101265@nixpkgs.nixlore.dev> <101265.rc513410838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101265#discussion_r513441366
X-GitHub-Login: teto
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

I've just commented wrapNeovimUnstable, I doubt anyone is going to use makeNeovimConfig and they can still look this issue up.
