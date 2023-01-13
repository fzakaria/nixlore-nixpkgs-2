From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/java: add binfmt option
Date: Fri, 13 Jan 2023 20:21:27 +0000
Message-ID: <208414.rc1069988347@nixpkgs.nixlore.dev>
In-Reply-To: <208414.patch.9fdd97298b6b@nixpkgs.nixlore.dev>
References: <208414@nixpkgs.nixlore.dev> <208414.patch.9fdd97298b6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208414#discussion_r1069988347
X-GitHub-Login: lilyinstarlight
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

```suggestion
          $JAVA_PATH -classpath "$classpath" "$class" "''${@:2}"
```

One more small nit, to make sure command args get passed through (I apologize if I'm being too nitpicky)
