From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/java: add binfmt option
Date: Fri, 13 Jan 2023 21:18:29 +0000
Message-ID: <208414.rc1070070193@nixpkgs.nixlore.dev>
In-Reply-To: <208414.patch.9fdd97298b6b@nixpkgs.nixlore.dev>
References: <208414@nixpkgs.nixlore.dev> <208414.patch.9fdd97298b6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208414#discussion_r1070070193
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

```suggestion
          $JAVA_HOME/bin/java -classpath "$classpath" "$class" "''${@:2}"
```

Does `$JAVA_PATH` even work for you? I made a NixOS test for this and `JAVA_PATH` does not seem to get set by the hook at all. I had to use `$JAVA_HOME/bin/java` for the test to succeed
