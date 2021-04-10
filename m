From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kime: init at 2.5.2
Date: Sat, 10 Apr 2021 19:42:41 +0000
Message-ID: <119058.rc611085346@nixpkgs.nixlore.dev>
In-Reply-To: <119058.patch.7ba68694a046@nixpkgs.nixlore.dev>
References: <119058@nixpkgs.nixlore.dev> <119058.patch.7ba68694a046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119058#discussion_r611085346
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/kime/default.nix b/pkgs/tools/inputmethods/kime/default.nix
> @@ -0,0 +1,120 @@
> [...]
> +
> +assert withIndicator -> dbus != null && dbus_libs != null && libdbusmenu != null;
> +assert withXim -> xorg != null && xlibs != null && cairo != null;
> +assert withGtk2 -> gtk2 != null;
> +assert withGtk3 -> gtk3 != null;
> +
> +assert withQt5 -> qt5 != null;
> +

```suggestion
```

This is not required as packages can't be actually null unless you override it which is not encouraged as it hides bugs.
