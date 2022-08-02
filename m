From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jprofiler-agent: init at 13.0.2
Date: Tue, 02 Aug 2022 12:19:11 +0000
Message-ID: <179963.rc935512026@nixpkgs.nixlore.dev>
In-Reply-To: <179963.patch.26fc203d4056@nixpkgs.nixlore.dev>
References: <179963@nixpkgs.nixlore.dev> <179963.patch.26fc203d4056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179963#discussion_r935512026
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/java/jprofiler/default.nix b/pkgs/development/tools/java/jprofiler/default.nix
> @@ -51,49 +97,31 @@ let
> [...]
>  
> -  darwin = stdenv.mkDerivation {
> -    inherit pname version src;
> +      '' + lib.optionalString stdenv.isDarwin ''
> +        mkdir -p $out/Applications
> +        ln -s $out/bin/${pname}.app $out/Applications/${nameApp}.app
> +        ln -s ${jdk.home} $out/.install4j/jre
> +      '';

```suggestion
      '' + ''
```
