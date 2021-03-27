From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GNOME 40 fixups
Date: Sat, 27 Mar 2021 00:03:20 +0000
Message-ID: <117735.rc602637677@nixpkgs.nixlore.dev>
In-Reply-To: <117735.patch.24b2f27656f1@nixpkgs.nixlore.dev>
References: <117735@nixpkgs.nixlore.dev> <117735.patch.24b2f27656f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117735#discussion_r602637677
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/gnome-calculator/default.nix b/pkgs/desktops/gnome-3/core/gnome-calculator/default.nix
> @@ -62,6 +62,9 @@ stdenv.mkDerivation rec {
>  
>    doCheck = true;
>  
> +  # Fixes running currency conversion tests
> +  preCheck = "export HOME=$TMPDIR";

```suggestion
  preCheck = ''
    export HOME=$TMPDIR
  '';
```
