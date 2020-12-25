From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epkowa: add support for 'Perfection V37/V370' scanners
Date: Fri, 25 Dec 2020 18:56:13 +0000
Message-ID: <107584.rc548902172@nixpkgs.nixlore.dev>
In-Reply-To: <107584.patch.70367f5bc9f1@nixpkgs.nixlore.dev>
References: <107584@nixpkgs.nixlore.dev> <107584.patch.70367f5bc9f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107584#discussion_r548902172
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/epkowa/default.nix b/pkgs/misc/drivers/epkowa/default.nix
> @@ -65,6 +65,40 @@ let plugins = {
> [...]
> +    nativeBuildInputs = [ autoPatchelfHook rpm ];
> +
> +    installPhase = ''
> +      cd plugins
> +      ${rpm}/bin/rpm2cpio iscan-plugin-perfection-v370-*.x86_64.rpm | ${cpio}/bin/cpio -idmv
> +
> +
> +      mkdir $out{,/share,/lib}

```suggestion
      mkdir -p $out/share $out/lib
```
