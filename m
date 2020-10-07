From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix picard crash: use consistent qt5 version
Date: Wed, 07 Oct 2020 13:16:02 +0000
Message-ID: <99465.rc501002509@nixpkgs.nixlore.dev>
In-Reply-To: <99465.rc500928062@nixpkgs.nixlore.dev>
References: <99465@nixpkgs.nixlore.dev> <99465.rc500928062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99465#discussion_r501002509
X-GitHub-Login: FRidh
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

Right. Applications are in top-level, libraries in `python-packages.nix`. Libraries have Python packages as parameters, applications do not. The messy part is when a package is to be used as both, in which case library usage takes precedence, and one uses `foo = with python3Packages; toPythonApplication mypackage;`.
