From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcompare: add darwin support
Date: Fri, 22 Oct 2021 09:40:47 +0000
Message-ID: <141413.rc734391065@nixpkgs.nixlore.dev>
In-Reply-To: <141413.patch.af48cf2b806f@nixpkgs.nixlore.dev>
References: <141413@nixpkgs.nixlore.dev> <141413.patch.af48cf2b806f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141413#discussion_r734391065
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/bcompare/default.nix b/pkgs/applications/version-management/bcompare/default.nix
> @@ -59,8 +31,67 @@ stdenv.mkDerivation rec {
> [...]
> +      tar xfz data.tar.gz
> +    '';
> +
> +    installPhase = ''
> +      mkdir -p $out/bin $out/lib $out/share
> +      cp -R usr/share $out/
> +      cp -R usr/lib $out/
> +      cp -R usr/bin $out/

```suggestion
      cp -r usr/{bin,lib,share} $out/
```
