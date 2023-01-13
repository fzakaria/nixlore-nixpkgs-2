From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/java: add binfmt option
Date: Fri, 13 Jan 2023 21:25:01 +0000
Message-ID: <208414.rc1070079611@nixpkgs.nixlore.dev>
In-Reply-To: <208414.rc1070070193@nixpkgs.nixlore.dev>
References: <208414@nixpkgs.nixlore.dev> <208414.rc1070070193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208414#discussion_r1070079611
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/java.nix b/nixos/modules/programs/java.nix
> @@ -40,12 +39,35 @@ in
> [...]
> +      java-class = {
> +        recognitionType = "extension";
> +        magicOrExtension = "class";
> +        interpreter = pkgs.writeShellScript "java-class-wrapper" ''
> +          test -e ${cfg.package}/nix-support/setup-hook && source ${cfg.package}/nix-support/setup-hook
> +          classpath=$(dirname "$1")
> +          class=$(basename "''${1%%.class}")
> +          $JAVA_PATH -classpath "$classpath" "$class" "''${@:2}"

When writing the test, I did realize that there could be value in being able to enable `programs.java.binfmt` independently of `programs.java.enable` (since the test only needed the first one but right now you have to enable both to get the registration). But I don't care much either way so I'll approve whichever you most prefer
