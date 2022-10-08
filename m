From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pyqt6-webengine: init
Date: Sat, 08 Oct 2022 08:14:49 +0000
Message-ID: <194833.rc990609587@nixpkgs.nixlore.dev>
In-Reply-To: <194833.patch.c6c52c521f50@nixpkgs.nixlore.dev>
References: <194833@nixpkgs.nixlore.dev> <194833.patch.c6c52c521f50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194833#discussion_r990609587
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
> @@ -1,41 +1,60 @@
> [...]
>      hash = "sha256-E7t+0AUndrgi4zfJth0w28RmWLqLyXMUCnueNf/gNi4=";
>      stripRoot = false;
>    };
>  
>    backendPackage =
> -   if backend == "webengine" then python3Packages.pyqtwebengine else
> +   if backend == "webengine" then if isQt6 then python3Packages.pyqt6-webengine else python3Packages.pyqtwebengine else
>     if backend == "webkit"    then python3Packages.pyqt5_with_qtwebkit else

It's very likely webkit will be dropped for the Qt 6 release, so you can remove this altogether.
