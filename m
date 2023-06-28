From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: Add wrapper
Date: Wed, 28 Jun 2023 17:07:16 +0000
Message-ID: <240246.rc1245524645@nixpkgs.nixlore.dev>
In-Reply-To: <240246.patch.0fab94a84469@nixpkgs.nixlore.dev>
References: <240246@nixpkgs.nixlore.dev> <240246.patch.0fab94a84469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240246#discussion_r1245524645
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/xonsh/wrapper.nix b/pkgs/shells/xonsh/wrapper.nix
> @@ -0,0 +1,24 @@
> [...]
> +runCommand "${xonsh.pname}-${xonsh.version}"
> +{
> +  inherit (xonsh) pname version meta;
> +} ''
> +  mkdir -p $out/bin
> +  for bin in ${lib.getBin xonsh}/bin/*; do
> +    ln -s ${pythonEnv}/bin/$(basename "$bin") $out/bin/
> +  done

```suggestion
  lndir ${lib.getBin xonsh}/bin $out/bin
```
lndir is under xorg.lndir but not important just an idea
