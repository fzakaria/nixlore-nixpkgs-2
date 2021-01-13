From: "kevingriffin" <kevingriffin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: native environment
Date: Wed, 13 Jan 2021 13:57:03 +0000
Message-ID: <108947.rc556537135@nixpkgs.nixlore.dev>
In-Reply-To: <108947.rc556506567@nixpkgs.nixlore.dev>
References: <108947@nixpkgs.nixlore.dev> <108947.rc556506567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108947#discussion_r556537135
X-GitHub-Login: kevingriffin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -105,72 +130,171 @@ in
> [...]
> +      {
> +        etc."fish/set-environment.fish".source = pkgs.runCommand "set-environment.fish" {
> +        nativeBuildInputs = [ pkgs.babelfish ];
> +      } ''
> +        ${pkgs.babelfish}/bin/babelfish < ${config.system.build.setEnvironment} > $out;
> +      '';
> +
> +       etc."fish/shellInit".source = pkgs.runCommand "shellInit" {

That's a good observation. I've done that, and in the process, hopefully cleaned up the indentation issue you mentioned. I also took @bouk's [advice](https://github.com/LnL7/nix-darwin/pull/270#discussion_r554938896) and made the files all have a .fish extension.
