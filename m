From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/java: add binfmt option
Date: Fri, 13 Jan 2023 21:23:32 +0000
Message-ID: <208414.rc1070077759@nixpkgs.nixlore.dev>
In-Reply-To: <208414.rc1070070193@nixpkgs.nixlore.dev>
References: <208414@nixpkgs.nixlore.dev> <208414.rc1070070193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208414#discussion_r1070077759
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

Okay, cool. So it's not just me. Here's the NixOS test I'm using, for the record:

`nixos/tests/java.nix`
```nix
import ./make-test-python.nix ({ pkgs, lib, ... }:
  let
    testJava = pkgs.writeText "Test.java" ''
        public class Test {
          public static void main(String[] args) {
            System.out.print(args[0]);
          }
        }
    '';

    java-binfmt-test = with pkgs; stdenv.mkDerivation {
      name = "java-binfmt-test";

      src = testJava;

      nativeBuildInputs = [ jdk ];

      unpackPhase = "cp $src Test.java";
      buildPhase = ''
        javac Test.java
        jar cvfe Test.jar Test Test.class
      '';
      installPhase = ''
        install -Dm0755 Test.class $out/share/java/Test.class
        install -Dm0755 Test.jar $out/share/java/Test.jar
      '';
    };
  in
{
  name = "java";

  nodes.machine = {
    programs.java = {
      enable = true;
      binfmt = true;
    };
  };

  testScript = ''
    machine.wait_for_unit("multi-user.target")
    assert machine.succeed("${java-binfmt-test}/share/java/Test.class shibboleth") == "shibboleth"
    assert machine.succeed("${java-binfmt-test}/share/java/Test.jar shibboleth") == "shibboleth"
  '';
})
```
