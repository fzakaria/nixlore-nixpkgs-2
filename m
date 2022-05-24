From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gpsbabel:_1.7.0_=E2=86=92_1.8.0?=
Date: Tue, 24 May 2022 19:22:40 +0000
Message-ID: <174284.rc880871895@nixpkgs.nixlore.dev>
In-Reply-To: <174284.patch.b39bd462400c@nixpkgs.nixlore.dev>
References: <174284@nixpkgs.nixlore.dev> <174284.patch.b39bd462400c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174284#discussion_r880871895
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26859,11 +26859,12 @@ with pkgs;
> [...]
> -    inherit (darwin) IOKit;
> -  };
> +  gpsbabel = libsForQt5.callPackage ../applications/misc/gpsbabel { };
>  
> -  gpsbabel-gui = libsForQt5.callPackage ../applications/misc/gpsbabel/gui.nix { };
> +  gpsbabel-gui = gpsbabel.override {
> +    withGUI = true;
> +    withDoc = true;

```suggestion
```
