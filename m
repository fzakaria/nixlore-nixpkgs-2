From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix qt512 builds
Date: Wed, 04 Nov 2020 13:08:06 +0000
Message-ID: <102761.rc517329669@nixpkgs.nixlore.dev>
In-Reply-To: <102761.patch.6e82fe58d22c@nixpkgs.nixlore.dev>
References: <102761@nixpkgs.nixlore.dev> <102761.patch.6e82fe58d22c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102761#discussion_r517329669
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/elisa.nix b/pkgs/applications/kde/elisa.nix
> @@ -42,5 +43,6 @@ mkDerivation rec {
>      description = "A simple media player for KDE";
>      license = licenses.gpl3;
>      maintainers = with maintainers; [ peterhoeg ];
> +    broken = builtins.compareVersions qtbase.version "5.14.0" < 0;

`broken = lib.versionOlder qtbase.version "5.14";`
