From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: native environment
Date: Wed, 13 Jan 2021 13:08:10 +0000
Message-ID: <108947.rc556506567@nixpkgs.nixlore.dev>
In-Reply-To: <108947.patch.1ef2f2924b4c@nixpkgs.nixlore.dev>
References: <108947@nixpkgs.nixlore.dev> <108947.patch.1ef2f2924b4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108947#discussion_r556506567
X-GitHub-Login: pacien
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

Weird indentation here and below. You could also factorise those blocs into a function.
