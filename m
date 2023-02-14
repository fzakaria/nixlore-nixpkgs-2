From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: graalvm17-ce: it's not possible to install graalvm components
Date: Tue, 14 Feb 2023 17:42:47 +0000
Message-ID: <202336.c1430134653@nixpkgs.nixlore.dev>
In-Reply-To: <202336@nixpkgs.nixlore.dev>
References: <202336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202336#issuecomment-1430134653
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After #216228 is merged, this will be possible:

```nix
{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    (graalvm11-ce.override {
      products = with graalvmCEPackages; [
        js-installable-svm-java11
        llvm-installable-svm-java11
        native-image-installable-svm-java11
        python-installable-svm-java11
        ruby-installable-svm-java11
        wasm-installable-svm-java11
      ];
    })
  ];
}
```

To add a new product should be fairly simple. You can see this commit for a simple example: https://github.com/NixOS/nixpkgs/pull/216228/commits/19e4e0a5e9465de8a60e7b62a37fa97d2dc06087.

The basic idea is to add the new product in `products_url` inside the `update.sh` script, run it with `FORCE=1 ./update.sh` to force it to rerun, generate a new `hashes.nix` file and create a derivation using the `buildGraalvmProduct` to allow it to be composed with the main `graalvm*-ce` derivations.
