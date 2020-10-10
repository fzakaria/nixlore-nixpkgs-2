From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kicad: add srcs parameter to allow configuring kicad versions
Date: Sat, 10 Oct 2020 18:49:46 +0000
Message-ID: <100066.rc502820337@nixpkgs.nixlore.dev>
In-Reply-To: <100066.patch.f2cb2c447d1b@nixpkgs.nixlore.dev>
References: <100066@nixpkgs.nixlore.dev> <100066.patch.f2cb2c447d1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100066#discussion_r502820337
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
> @@ -1,52 +1,119 @@
> [...]
> +    group = "kicad";
> +    owner = "libraries";
> +    repo = "kicad-${name}";
> +    rev = versionsImport.${baseName}.libVersion.libSources.${name}.rev;
> +    sha256 = versionsImport.${baseName}.libVersion.libSources.${name}.sha256;
> +  };
> +
> +  srcOverridep = attr: (!stable && srcs ? ${attr});

More readble IMO:

```suggestion
  srcOverridep = attr: (!stable && builtins.hasAttr attr srcs);
```
