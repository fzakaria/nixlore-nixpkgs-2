From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt5: Add debugging symbols in development builds
Date: Tue, 12 Jan 2021 23:47:16 +0000
Message-ID: <109239.rc556170937@nixpkgs.nixlore.dev>
In-Reply-To: <109239.patch.0c0d5a2dc411@nixpkgs.nixlore.dev>
References: <109239@nixpkgs.nixlore.dev> <109239.patch.0c0d5a2dc411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109239#discussion_r556170937
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
> @@ -162,6 +162,8 @@ stdenv.mkDerivation {
>    qtQmlPrefix = "lib/qt-${qtCompatVersion}/qml";
>    qtDocPrefix = "share/doc/qt-${qtCompatVersion}";
>  
> +  dontStrip = developerBuild;

```suggestion
  # don't strip away debugging symbols when build with developerBuild
  dontStrip = developerBuild;
```

I think we should explain this because generally we strip everything.
