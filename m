From: "AurelienRichez" <AurelienRichez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk21, openjfx21: init at 21
Date: Tue, 03 Oct 2023 11:26:15 +0000
Message-ID: <258507.rc1343945113@nixpkgs.nixlore.dev>
In-Reply-To: <258507.patch.b4bdd0c4f203@nixpkgs.nixlore.dev>
References: <258507@nixpkgs.nixlore.dev> <258507.patch.b4bdd0c4f203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258507#discussion_r1343945113
X-GitHub-Login: AurelienRichez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/darwin/21.nix b/pkgs/development/compilers/openjdk/darwin/21.nix
> @@ -0,0 +1,92 @@
> [...]
> +    aarch64-darwin = {
> +      arch = "aarch64";
> +      zuluVersion = "20.28.85";
> +      jdkVersion = "21.0.0";
> +      hash =
> +        if enableJavaFX then ""
> +        else "";
> +    };

Here's what I got for the zulu packages. 

```suggestion
  # Details from https://www.azul.com/downloads/?version=java-21-lts&os=macos&package=jdk#zulu
  # Note that the latest build may differ by platform
  dist = {
    x86_64-darwin = {
      arch = "x64";
      zuluVersion = "21.28.85";
      jdkVersion = "21.0.0";
      hash =
        if enableJavaFX then "sha256-QrgEpLaNGc2aNFF38z2ckUTCpweKnuALYLOWATZFJPA="
        else "sha256-ljm4fbWG0MifepiSrkf0IeRCxkuXuuvf8xeI++IyZb0=";
    };

    aarch64-darwin = {
      arch = "aarch64";
      zuluVersion = "21.28.85";
      jdkVersion = "21.0.0";
      hash =
        if enableJavaFX then "sha256-PUVB/R1K1dLTi1FsOYIvcI76M6EYYeMG1Bm+oMno//Y="
        else "sha256-KnqZo+omPb2NMqZ9Hm42O6iyXGRcgm9eFnoCu6+v8fo=";
    };
```
