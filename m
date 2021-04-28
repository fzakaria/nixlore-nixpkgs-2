From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jre_minimal: add basic test
Date: Wed, 28 Apr 2021 18:34:24 +0000
Message-ID: <121043.rc622440013@nixpkgs.nixlore.dev>
In-Reply-To: <121043.patch.b21d1ae87235@nixpkgs.nixlore.dev>
References: <121043@nixpkgs.nixlore.dev> <121043.patch.b21d1ae87235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121043#discussion_r622440013
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/tests/test_jre_minimal_with_logging.nix b/pkgs/development/compilers/openjdk/tests/test_jre_minimal_with_logging.nix
> @@ -0,0 +1,21 @@
> [...]
> +  hello-logging = callPackage ./hello-logging.nix {
> +    jdk = jdk;
> +    jre = (jre_minimal.override {
> +      modules = [
> +        "java.base"
> +        "java.logging"
> +      ];
> +    });

```suggestion
    jre = jre_minimal.override {
      modules = [
        "java.base"
        "java.logging"
      ];
    };
```
