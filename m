From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zing: init at 24.03.0.0
Date: Thu, 01 Feb 2024 20:01:28 +0000
Message-ID: <256354.rc1475078894@nixpkgs.nixlore.dev>
In-Reply-To: <256354@nixpkgs.nixlore.dev>
References: <256354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256354#discussion_r1475078894
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zing/default.nix b/pkgs/development/compilers/zing/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +          public static void main(String[] args) {
> +            System.out.println("Hello World");
> +          }
> +        }
> +      ''
> +    } > HelloWorld.java
> +
> +    $out/bin/javac HelloWorld.java

I think this looks a bit cleaner, but it's not very important.

```suggestion
  helloWorldJava = ''
    public class HelloWorld {
      public static void main(String[] args) {
        System.out.println("Hello World");
      }
    }
  '';
  passAsFile = [ "helloWorldJava" ];

  doInstallCheck = stdenvNoCC.buildPlatform.system
    == stdenvNoCC.hostPlatform.system;
  installCheckPhase = ''
    runHook preInstallCheck

    pushd "$(mktemp -d)"

    cp "$helloWorldJavaPath" HelloWorld.java
    $out/bin/javac HelloWorld.java
```
