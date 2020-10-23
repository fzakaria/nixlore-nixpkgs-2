From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wrap neovim but without its configuration file
Date: Fri, 23 Oct 2020 12:53:45 +0000
Message-ID: <101265.rc510862656@nixpkgs.nixlore.dev>
In-Reply-To: <101265.rc509611977@nixpkgs.nixlore.dev>
References: <101265@nixpkgs.nixlore.dev> <101265.rc509611977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101265#discussion_r510862656
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
> @@ -0,0 +1,178 @@
> [...]
> +}:
> +let
> +  # vimWithRC pass it args
> +  # need a function that generates wrapperArgs + customRC and then one can create its own package from that.
> +  # should let the user write its own file.
> +  makeNeovimConfig =
> +    {
> +    withPython ? false

in fact I should make it even lower level, like just accept a pythonEnv and if null assume python is disabled.

EDIT: may be an issue when adding dependencies from the vim plugin packages, so maybe I can't do it after all
