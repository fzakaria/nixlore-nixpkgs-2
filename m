From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gramps: 5.1.4 -> 5.1.6
Date: Thu, 04 Jan 2024 12:39:38 +0000
Message-ID: <250953.rc1441702612@nixpkgs.nixlore.dev>
In-Reply-To: <250953.patch.68a106ac1949@nixpkgs.nixlore.dev>
References: <250953@nixpkgs.nixlore.dev> <250953.patch.68a106ac1949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250953#discussion_r1441702612
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gramps/default.nix b/pkgs/applications/misc/gramps/default.nix
> @@ -1,18 +1,36 @@
> [...]
> -in buildPythonApplication rec {
> -  version = "5.1.4";
> +in
> +buildPythonApplication rec {
> +  version = "5.1.6";
>    pname = "gramps";
>  
>    nativeBuildInputs = [ wrapGAppsHook intltool gettext gobject-introspection ];

```suggestion
  nativeBuildInputs = [ wrapGAppsHook intltool gettext gobject-introspection pythonPackages.setuptools ];
```
add setuptools to `nativeBuildInputs` and pytestCheckHook to `nativeCheckInputs` to avoid a legacy setup.
