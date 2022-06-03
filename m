From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xorg.xf86videoopenchrome: pull upstream fix for -fno-common toolchain
Date: Fri, 03 Jun 2022 15:12:41 +0000
Message-ID: <176074.rc889038711@nixpkgs.nixlore.dev>
In-Reply-To: <176074.patch.97acd9dd773c@nixpkgs.nixlore.dev>
References: <176074@nixpkgs.nixlore.dev> <176074.patch.97acd9dd773c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176074#discussion_r889038711
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
> @@ -878,6 +878,14 @@ self: super:
>  
>    xf86videoopenchrome = super.xf86videoopenchrome.overrideAttrs (attrs: {
>      buildInputs = attrs.buildInputs ++ [ self.libXv ];
> +    patches = [
> +      # Pull upstream fix for -fno-common toolchains.
> +      (fetchpatch {
> +        name ="fno-common.patch";

```suggestion
        name = "fno-common.patch";
```
