From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: add derivation to generate bespoke minimal JRE's
Date: Wed, 04 Nov 2020 16:33:57 +0000
Message-ID: <98383.rc517475270@nixpkgs.nixlore.dev>
In-Reply-To: <98383.rc516787507@nixpkgs.nixlore.dev>
References: <98383@nixpkgs.nixlore.dev> <98383.rc516787507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98383#discussion_r517475270
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/jre.nix b/pkgs/development/compilers/openjdk/jre.nix
> @@ -0,0 +1,19 @@
> [...]
> +}:
> +
> +let
> +  jre = runCommand "${jdk.name}-jre" rec {
> +    nativeBuildInputs = [ patchelf ];
> +    buildInputs = [ jdk ];
> +    passthru = {
> +      home = "${jre}";

https://nixos.org/manual/nixpkgs/stable/#sec-language-java:

>  Note all JDKs passthru `home`, so if your application requires environment variables like `JAVA_HOME` being set, that can be done in a generic fashion with the `--set` argument of `makeWrapper`:
>
> `--set JAVA_HOME ${jdk.home}`
