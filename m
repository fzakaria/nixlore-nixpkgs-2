From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix picard crash: use consistent qt5 version
Date: Wed, 07 Oct 2020 12:14:22 +0000
Message-ID: <99465.rc500962215@nixpkgs.nixlore.dev>
In-Reply-To: <99465.rc500928062@nixpkgs.nixlore.dev>
References: <99465@nixpkgs.nixlore.dev> <99465.rc500928062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99465#discussion_r500962215
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22656,7 +22656,7 @@ in
>  
>    pianobooster = qt5.callPackage ../applications/audio/pianobooster { };
>  
> -  picard = callPackage ../applications/audio/picard { };
> +  picard = python3Packages.callPackage ../applications/audio/picard { };

Using the `callPackage` of a sub-scope is officially recommended by the nixpkgs manual:

> **Adding an application to Nixpkgs.**  Add a Qt application to all-packages.nix using libsForQt5.callPackage instead of the usual callPackage. The former ensures that all dependencies are built with the same version of Qt.
– https://nixos.org/manual/nixpkgs/stable/#sec-language-qt

**Edit:** One could even say: For an interpreted program, always use the `callPackages` from the scope of your interpreter, which should provide consistent dependencies (otherwise it's a bug).
