From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findimagedupes: init at 2.19.1
Date: Sat, 20 Nov 2021 19:52:42 +0000
Message-ID: <144306.rc753708252@nixpkgs.nixlore.dev>
In-Reply-To: <144306.patch.f328da45aeb0@nixpkgs.nixlore.dev>
References: <144306@nixpkgs.nixlore.dev> <144306.patch.f328da45aeb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144306#discussion_r753708252
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -17838,6 +17840,25 @@ let
> [...]
> +    buildInputs = [ pkgs.graphicsmagick.dev ];
> +    outputs = [ "out" "dev" ]; # no devdoc
> +    unpackPhase = ''
> +      cp -r ${pkgs.graphicsmagick.dev} $out
> +    '';
> +    dontConfigure = "false";
> +    dontBuild = "false";
> +    dontInstall = "false";

```suggestion
    dontConfigure = false;
    dontBuild = false;
    dontInstall = false;
```
those are booleans and not strings.
