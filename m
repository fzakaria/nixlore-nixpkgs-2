From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx: build offline documentation
Date: Sun, 08 May 2022 22:08:15 +0000
Message-ID: <172016.rc867547587@nixpkgs.nixlore.dev>
In-Reply-To: <172016.patch.aa9eb4509c2b@nixpkgs.nixlore.dev>
References: <172016@nixpkgs.nixlore.dev> <172016.patch.aa9eb4509c2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172016#discussion_r867547587
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
> @@ -114,8 +117,12 @@ stdenv.mkDerivation {
> [...]
> -  preConfigure = preConfigure
> -    + concatMapStringsSep "\n" (mod: mod.preConfigure or "") modules;
> +  # Disable _multioutConfig hook which adds --bindir=$out/bin into configureFlags,
> +  # which breaks build, since nginx does not actually use autoconf.
> +  preConfigure = ''
> +    setOutputFlags=
> +    '' + preConfigure
> +       + concatMapStringsSep "\n" (mod: mod.preConfigure or "") modules;

```suggestion
  '' + preConfigure
     + concatMapStringsSep "\n" (mod: mod.preConfigure or "") modules;
```
