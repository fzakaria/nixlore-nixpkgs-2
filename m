From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrbk: 0.29.1 -> 0.31.3
Date: Mon, 18 Jan 2021 00:35:24 +0000
Message-ID: <99303.rc559264657@nixpkgs.nixlore.dev>
In-Reply-To: <99303.patch.f28de9c95057@nixpkgs.nixlore.dev>
References: <99303@nixpkgs.nixlore.dev> <99303.patch.f28de9c95057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99303#discussion_r559264657
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/btrbk/default.nix b/pkgs/tools/backup/btrbk/default.nix
> @@ -36,11 +53,20 @@ stdenv.mkDerivation rec {
> [...]
> +    versionLister = writeShellScript "btrbk-versionLister" ''
> +      echo "# Versions for $1:" >> "$2"
> +      ${curl}/bin/curl -s https://digint.ch/btrbk/download.html | ${perl}/bin/perl -lne 'print $1 if /
> - btrbk-([0-9.]*) /'
> +    '';
> +  };
> +
>    meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
