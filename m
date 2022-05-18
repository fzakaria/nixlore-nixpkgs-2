From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Wed, 18 May 2022 19:07:37 +0000
Message-ID: <162484.rc876250168@nixpkgs.nixlore.dev>
In-Reply-To: <162484.rc875972769@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.rc875972769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r876250168
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/keter.nix b/nixos/tests/keter.nix
> @@ -0,0 +1,32 @@
> [...]
> +      keterPackage = pkgs.haskellPackages.keter;
> +        bundle = {
> +            domain = "example.com";
> +            package = pkgs.writeShellScriptBin "run" ''
> +              #! /bin/sh
> +              ${pkgs.python3}/bin/python -m http.server $PORT
> +            '';
> +            executable = "run";

yes this is a derivation now.
