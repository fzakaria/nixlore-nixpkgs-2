From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kgoldrunner: init at 21.08.0
Date: Tue, 08 Mar 2022 21:14:10 +0000
Message-ID: <138923.rc822076568@nixpkgs.nixlore.dev>
In-Reply-To: <138923.patch.2256a46d360f@nixpkgs.nixlore.dev>
References: <138923@nixpkgs.nixlore.dev> <138923.patch.2256a46d360f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138923#discussion_r822076568
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kgoldrunner.nix b/pkgs/applications/kde/kgoldrunner.nix
> @@ -0,0 +1,15 @@
> [...]
> +  nativeBuildInputs = [ extra-cmake-modules ];
> +  buildInputs = [ kio kxmlgui libkdegames ];
> +
> +  meta = with lib; {
> +    homepage = "https://apps.kde.org/kgoldrunner/";
> +    description = "Hunt gold, dodge enemies and solve puzzles";
> +    license = licenses.gpl2Plus;
> +    platforms = platforms.linux;

```suggestion
    platforms = platforms.linux;
    broken = versionOlder qtbase.version "5.13";
```
Like that @SuperSandro2000? Or is it just broken for 5.12?
