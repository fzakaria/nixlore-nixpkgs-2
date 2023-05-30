From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad: add bash completion
Date: Tue, 30 May 2023 05:47:11 +0000
Message-ID: <234939.rc1209733061@nixpkgs.nixlore.dev>
In-Reply-To: <234939.patch.4c8943c83097@nixpkgs.nixlore.dev>
References: <234939@nixpkgs.nixlore.dev> <234939.patch.4c8943c83097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234939#discussion_r1209733061
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/nomad/default.nix b/pkgs/applications/networking/cluster/nomad/default.nix
> @@ -23,11 +24,18 @@ let
> [...]
>        #  Nomad release commits include the compiled version of the UI, but the file
>        #  is only included if we build with the ui tag.
>        tags = [ "ui" ];
>  
> +      postInstall = ''
> +        echo "complete -C $out/bin/nomad nomad" > nomad.bash
> +        installShellCompletion nomad.bash
> +      '';

The HashiCorp docs for Nomad talk about bash completion here: https://developer.hashicorp.com/nomad/docs/commands#autocomplete

This document says to run `nomad -autocomplete-install` in order to install autocompletion.  All this command does is add the line `complete -C nomad nomad` to the end of your `~/.bashrc`.  So this PR basically does the same thing, but in the Nix build.

I just copied this approach from how Vault installs bash completion:

https://github.com/NixOS/nixpkgs/blob/1eaf23e8febf68394df1e6d3304c7a02dbf4c59c/pkgs/tools/security/vault/default.nix#L33-L35
