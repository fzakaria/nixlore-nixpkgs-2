From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beamerpresenter: 0.1.3 -> 0.2.0
Date: Sun, 09 May 2021 22:16:28 +0000
Message-ID: <122395.rc628950658@nixpkgs.nixlore.dev>
In-Reply-To: <122395.rc628949570@nixpkgs.nixlore.dev>
References: <122395@nixpkgs.nixlore.dev> <122395.rc628949570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122395#discussion_r628950658
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/beamerpresenter/default.nix b/pkgs/applications/office/beamerpresenter/default.nix
> @@ -1,39 +1,36 @@
> [...]
> +    sha256 = "10i5nc5b5syaqvsixam4lmfiz3b5cphbjfgfqavi5jilq769792a";
>    };
>  
>    nativeBuildInputs = [ qmake installShellFiles ];
> -  buildInputs = [ qtbase qtmultimedia poppler ];
> +  buildInputs = [ qtbase qtmultimedia mupdf jbig2dec openjpeg gumbo ];
> +
> +  qmakeFlags = [ "RENDERER=mupdf" ];

The [AUR package] made by the author of the software seems to have switched to mupdf.
The README says that it can be built with both at the same time but this currently results in a [segfault].

[AUR package]: https://aur.archlinux.org/packages/beamerpresenter/
[segfault]: https://github.com/stiglers-eponym/BeamerPresenter/tree/v0.2.0#known-problems
