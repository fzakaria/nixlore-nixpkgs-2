From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pyqt6-webengine: init
Date: Sat, 08 Oct 2022 20:22:23 +0000
Message-ID: <194833.rc990691528@nixpkgs.nixlore.dev>
In-Reply-To: <194833.rc990609587@nixpkgs.nixlore.dev>
References: <194833@nixpkgs.nixlore.dev> <194833.rc990609587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194833#discussion_r990691528
X-GitHub-Login: nrdxp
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

I agree it should be dropped, but we should probably wait until the qt6 work makes it into a release. For now, I already added an assertion to ensure webkit is never enabled on the qt6 build:
https://github.com/NixOS/nixpkgs/blob/ae28acabb0884a1f46b4b741a8f51e303b75042d/pkgs/applications/networking/browsers/qutebrowser/default.nix#L44
