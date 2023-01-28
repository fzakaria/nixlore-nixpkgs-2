From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix Julia packages with binary blobs failures and add `withPackages` attribute
Date: Sat, 28 Jan 2023 21:05:16 +0000
Message-ID: <210685.rc1089812721@nixpkgs.nixlore.dev>
In-Reply-To: <210685.patch.b7eb5d387c47@nixpkgs.nixlore.dev>
References: <210685@nixpkgs.nixlore.dev> <210685.patch.b7eb5d387c47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210685#discussion_r1089812721
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/with-packages.nix b/pkgs/development/compilers/julia/with-packages.nix
> @@ -0,0 +1,55 @@
> [...]
> +      # On Wayland, without setting GDK_BACKEND to X11, we get
> +      # "Gdk-CRITICAL" messages.  We may remove it in the future. The
> +      # '*' means that if X11 is not available, it will try other
> +      # backends.
> +      profile = ''
> +          export FONTCONFIG_FILE=/etc/fonts/fonts.conf
> +          export GDK_BACKEND="x11,*"
> +          '';

```suggestion
      profile = ''
        export FONTCONFIG_FILE=/etc/fonts/fonts.conf
        export GDK_BACKEND="x11,*"
      '';
```
