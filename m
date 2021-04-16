From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] lxqt: 0.16.0 -> 0.17.0
Date: Fri, 16 Apr 2021 00:54:07 +0000
Message-ID: <119577.rc614486047@nixpkgs.nixlore.dev>
In-Reply-To: <119577.rc614458536@nixpkgs.nixlore.dev>
References: <119577@nixpkgs.nixlore.dev> <119577.rc614458536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119577#discussion_r614486047
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxqt/obconf-qt/default.nix b/pkgs/desktops/lxqt/obconf-qt/default.nix
> @@ -11,6 +11,7 @@
>  , lxqt-build-tools
>  , openbox
>  , lxqtUpdateScript
> +, perl
>  }:
>  
>  mkDerivation rec {

It may be related to other dependences which have been updated. `lxqt-build-tools` for instance has been updated. Without  `perl` in the dependence list, building fails at the configuration phase:

```
CMake Error at /nix/store/8kpnrqj3palxjvawyjrnfdmnig0b33wy-cmake-3.19.7/share/cmake-3.19/Modules/FindPackageHandleStandardArgs.cmake:218 (message):
  Could NOT find Perl (missing: PERL_EXECUTABLE)
Call Stack (most recent call first):
  /nix/store/8kpnrqj3palxjvawyjrnfdmnig0b33wy-cmake-3.19.7/share/cmake-3.19/Modules/FindPackageHandleStandardArgs.cmake:582 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/8kpnrqj3palxjvawyjrnfdmnig0b33wy-cmake-3.19.7/share/cmake-3.19/Modules/FindPerl.cmake:82 (FIND_PACKAGE_HANDLE_STANDARD_ARGS)
  /nix/store/d4hlixz1vpahcy924a8bykqvp3qi1zj4-lxqt-build-tools-0.9.0/share/cmake/lxqt-build-tools/modules/LXQtTranslateDesktop.cmake:27 (find_package)
  CMakeLists.txt:46 (include)
```

It seems to be a requirement of the new version of `lxqt-build-tools`, related to translations.

I have tried using `propagatedNativeBuildInputs` hoping it existed and worked similar to `propagatedBuildInputs`, but with no success.
