From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/java: add binfmt option
Date: Fri, 13 Jan 2023 20:26:26 +0000
Message-ID: <208414.rc1069994117@nixpkgs.nixlore.dev>
In-Reply-To: <208414.rc1069988347@nixpkgs.nixlore.dev>
References: <208414@nixpkgs.nixlore.dev> <208414.rc1069988347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208414#discussion_r1069994117
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/java.nix b/nixos/modules/programs/java.nix
> @@ -55,9 +52,10 @@ in {
> [...]
>          interpreter = pkgs.writeShellScript "java-class-wrapper" ''
> -          file=''${1%%.class}
> -          file=''${file/.\//}
> -          java $file
> +          test -e ${cfg.package}/nix-support/setup-hook && source ${cfg.package}/nix-support/setup-hook
> +          classpath=$(dirname "$1")
> +          class=$(basename "''${1%%.class}")
> +          $JAVA_PATH -classpath "$classpath" "$class"

And done
