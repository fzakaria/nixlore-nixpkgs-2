From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_raysession:_Fix_issues_with_qt_not_being_patche?= =?utf-8?q?d_(can=E2=80=99t_find_platform,_qt_version_mismatch_error_etc)?=
Date: Fri, 09 Jun 2023 12:49:43 +0000
Message-ID: <236762.rc1224260227@nixpkgs.nixlore.dev>
In-Reply-To: <236762.rc1223803487@nixpkgs.nixlore.dev>
References: <236762@nixpkgs.nixlore.dev> <236762.rc1223803487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236762#discussion_r1224260227
X-GitHub-Login: tobiasBora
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

I don't get it: what's the advantage of this compared to doing `qt5.wrapQtAppHook` as I do now? For me it is just harder to test as I need to remember to supply the good arguments to callPackage, and I only saw a single other package (by the same author) importing qttools this way. Am I missing something?
