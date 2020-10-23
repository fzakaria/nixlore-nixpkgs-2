From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wrap neovim but without its configuration file
Date: Fri, 23 Oct 2020 12:46:30 +0000
Message-ID: <101265.rc510858630@nixpkgs.nixlore.dev>
In-Reply-To: <101265.rc509611977@nixpkgs.nixlore.dev>
References: <101265@nixpkgs.nixlore.dev> <101265.rc509611977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101265#discussion_r510858630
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

i wonder if we should not drop python2 at this point. Next neovim release doesnt support python2.
