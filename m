From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_raysession:_Fix_issues_with_qt_not_being_patche?= =?utf-8?q?d_(can=E2=80=99t_find_platform,_qt_version_mismatch_error_etc)?=
Date: Mon, 12 Jun 2023 14:02:45 +0000
Message-ID: <236762.rc1226719281@nixpkgs.nixlore.dev>
In-Reply-To: <236762.rc1223803487@nixpkgs.nixlore.dev>
References: <236762@nixpkgs.nixlore.dev> <236762.rc1223803487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236762#discussion_r1226719281
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11652,9 +11652,7 @@ with pkgs;
>  
>    pystring = callPackage ../development/libraries/pystring { };
>  
> -  raysession = python3Packages.callPackage ../applications/audio/raysession {
> -    inherit (qt5) qttools;
> -  };
> +  raysession = python3Packages.callPackage ../applications/audio/raysession {};

Not only `qttools`, but there are other examples like `qmake`, `qtbase`, `wrapQtAppsHook`, etc. It is also commonly done in other namespaces, not just `qt5`.
The advantage is that you can separate qt version changes from application changes. For example, `qutebrowser`.

On the other hand, it does not seem to be that much of an advantage for this application, but I do not think it is necessary to change it actively.
