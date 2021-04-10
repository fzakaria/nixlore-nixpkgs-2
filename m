From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kime: init at 2.5.2
Date: Sat, 10 Apr 2021 19:43:01 +0000
Message-ID: <119058.rc611085362@nixpkgs.nixlore.dev>
In-Reply-To: <119058.patch.7ba68694a046@nixpkgs.nixlore.dev>
References: <119058@nixpkgs.nixlore.dev> <119058.patch.7ba68694a046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119058#discussion_r611085362
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/kime/default.nix b/pkgs/tools/inputmethods/kime/default.nix
> @@ -0,0 +1,120 @@
> [...]
> +
> +assert withQt5 -> qt5 != null;
> +
> +let
> +  cmake_args = []
> +  ++ optionals withGtk2 ["-DENABLE_GTK2=ON"]
> +  ++ optionals withGtk3 ["-DENABLE_GTK3=ON"]
> +  ++ optionals withQt5 ["-DENABLE_QT5=ON"];

```suggestion
  cmake_args = lib.optionals withGtk2 ["-DENABLE_GTK2=ON"]
  ++ lib.optionals withGtk3 ["-DENABLE_GTK3=ON"]
  ++ lib.optionals withQt5 ["-DENABLE_QT5=ON"];
```
