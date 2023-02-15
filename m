From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tokyo-night-gtk: init at 2023.01.17
Date: Wed, 15 Feb 2023 01:22:28 +0000
Message-ID: <216098.rc1106552205@nixpkgs.nixlore.dev>
In-Reply-To: <216098.rc1105208022@nixpkgs.nixlore.dev>
References: <216098@nixpkgs.nixlore.dev> <216098.rc1105208022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216098#discussion_r1106552205
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/tokyo-night-gtk/default.nix b/pkgs/data/themes/tokyo-night-gtk/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  };
> +
> +  propagatedUserEnvPkgs = [
> +    gtk-engine-murrine
> +  ];
> +
> +  buildInputs = [
> +    gnome-themes-extra

Trying building it with the patch below applied:
```
--- a/pkgs/data/themes/catppuccin-gtk/default.nix
+++ b/pkgs/data/themes/catppuccin-gtk/default.nix
@@ -40,7 +40,6 @@ stdenvNoCC.mkDerivation rec {
   nativeBuildInputs = [ gtk3 sassc ];

   buildInputs = [
-    gnome-themes-extra
     (python3.withPackages (ps: [ ps.catppuccin ]))
   ];
```
And there's no difference in the output according to `diff -r`
Yes, that package should also be adjusted, maybe together with many other theme packages.
