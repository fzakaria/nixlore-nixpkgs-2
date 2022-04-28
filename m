From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-secrets: 6.1 -> 6.4
Date: Thu, 28 Apr 2022 20:46:55 +0000
Message-ID: <170479.rc861297948@nixpkgs.nixlore.dev>
In-Reply-To: <170479.rc860671040@nixpkgs.nixlore.dev>
References: <170479@nixpkgs.nixlore.dev> <170479.rc860671040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170479#discussion_r861297948
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gnome-secrets/default.nix b/pkgs/applications/misc/gnome-secrets/default.nix
> @@ -45,21 +44,17 @@ python3Packages.buildPythonApplication rec {
>      glib
>      gdk-pixbuf
>      libadwaita
> +    python3Packages.libpwquality.dev # Use python-enabled libpwquality

Doesn't work.

```
Run-time dependency pwquality found: NO (tried pkgconfig)

meson.build:47:0: ERROR: Dependency "pwquality" not found, tried pkgconfig
```

```nix
nix-repl> "${python3Packages.libpwquality.py}"                        
"/nix/store/2ylr1v59zp1k9z9vw1l9hq3xgjaslagc-libpwquality-1.4.4-py"

nix-repl> "${python3Packages.libpwquality.py.dev}"
"/nix/store/kamd22r74zs83jlsaszm34sk9d5n56f1-libpwquality-1.4.4-dev"

nix-repl> "${lib.getOutput "dev" python3Packages.libpwquality.py}"
"/nix/store/2ylr1v59zp1k9z9vw1l9hq3xgjaslagc-libpwquality-1.4.4-py"
```
