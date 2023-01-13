From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/java: add binfmt option
Date: Fri, 13 Jan 2023 20:12:28 +0000
Message-ID: <208414.rc1069978925@nixpkgs.nixlore.dev>
In-Reply-To: <208414.rc1069861727@nixpkgs.nixlore.dev>
References: <208414@nixpkgs.nixlore.dev> <208414.rc1069861727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208414#discussion_r1069978925
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/java.nix b/nixos/modules/programs/java.nix
> @@ -40,12 +38,38 @@ in
> [...]
>  
> +    boot.binfmt.registrations = mkIf cfg.binfmt {
> +      java-class = {
> +        recognitionType = "extension";
> +        magicOrExtension = "class";
> +        interpreter = pkgs.writeShellScript "java-class-wrapper" ''
> +          file=''${1%%.class}
> +          file=''${file/.\//}

Yeah that's correct. That second `file=` line is not going to work right unless the file is executed as `./FileName.class`. We should be extracting the basename without the .class to pass to `java` and then setting the classpath to the directory that file is in. So something like this:

```sh
classpath="$(dirname "$1")"
class="$(basename "${1%%.class}")"
$JAVA_PATH -classpath "$classpath" "$class" "${@:2}"
```

instead of the 3 lines currently used
