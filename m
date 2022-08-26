From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] x11: Source startup files for various shells
Date: Fri, 26 Aug 2022 08:37:29 +0000
Message-ID: <187620.rc955802384@nixpkgs.nixlore.dev>
In-Reply-To: <187620.rc955418468@nixpkgs.nixlore.dev>
References: <187620@nixpkgs.nixlore.dev> <187620.rc955418468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187620#discussion_r955802384
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sddm.nix b/nixos/tests/sddm.nix
> @@ -65,5 +66,99 @@ let
> [...]
> +  key = shell name
> +  value = list of profile files
> +          these files will be created in user's home directory
> +          each will be prefixed with a "."
> +  */
> +  profileTestConfigs = {
> +    bash = [ "bash_profile" "bash_login" "profile" ];
> +    #zsh = [ "zprofile" ];

Because of the [TODO](https://github.com/NixOS/nixpkgs/pull/187620/files#diff-b8e8944f0cb9e102b2bccd7313bc864b1b323d6fde5756c4a0f644a25829d481R87) later on. I haven't figured out how to set the default shell of the user or the system programmatically.

The options I see for this line are:
  - removed it
  - add a comment pointing to the TODO
  - create a new issue and add the issue number to the related lines e.g `# TODO #12345`

What do you think?
