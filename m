From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prism-model-checker: init at 4.8.1
Date: Tue, 05 Nov 2024 20:38:08 +0000
Message-ID: <237540.rc1829971763@nixpkgs.nixlore.dev>
In-Reply-To: <237540.r2416641702@nixpkgs.nixlore.dev>
References: <237540@nixpkgs.nixlore.dev> <237540.r2416641702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237540#discussion_r1829971763
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -667,6 +667,13 @@ with pkgs;
>  
>    buildcatrust = with python3.pkgs; toPythonApplication buildcatrust;
>  
> +  prism-model-checker-unwrapped = callPackage ../by-name/pr/prism-model-checker-unwrapped/package.nix {
> +      java = openjdk17;
> +      # makefile hardcodes gcc for darwin
> +      stdenv = if stdenv.isDarwin then gccStdenv else stdenv;

```suggestion
      stdenv = if stdenv.hostPlatform.isDarwin then gccStdenv else stdenv;
```
