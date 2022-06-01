From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tigervnc: add support for darwin
Date: Wed, 01 Jun 2022 14:49:11 +0000
Message-ID: <173797.rc886901353@nixpkgs.nixlore.dev>
In-Reply-To: <173797.patch.1d75d656e002@nixpkgs.nixlore.dev>
References: <173797@nixpkgs.nixlore.dev> <173797.patch.1d75d656e002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173797#discussion_r886901353
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/tigervnc/default.nix b/pkgs/tools/admin/tigervnc/default.nix
> @@ -76,31 +94,67 @@ stdenv.mkDerivation rec {
> [...]
> +    libtool
> +    makeWrapper
> +    utilmacros
> +    zlib
> +  ] ++ xorg.xorgserver.nativeBuildInputs);
> +
> +  propagatedBuildInputs = lib.optional stdenv.isLinux
> +    xorg.xorgserver.propagatedBuildInputs;

```suggestion
  propagatedBuildInputs = lib.optional stdenv.isLinux xorg.xorgserver.propagatedBuildInputs;
```
