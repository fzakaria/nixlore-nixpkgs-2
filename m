From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyprpaper: init at unstable-2022-07-04
Date: Tue, 05 Jul 2022 11:32:41 +0000
Message-ID: <180192.rc913693139@nixpkgs.nixlore.dev>
In-Reply-To: <180192.patch.70b5ad5eca9f@nixpkgs.nixlore.dev>
References: <180192@nixpkgs.nixlore.dev> <180192.patch.70b5ad5eca9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180192#discussion_r913693139
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/hyprpaper/default.nix b/pkgs/tools/wayland/hyprpaper/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    sha256 = "sha256-UZSRcj+CckUDllBtmlIcwA+xXUonpJZl3zC151IV3f0=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +    wayland-scanner
> +  ];

```suggestion
, wlroots
, gitMinimal
}:

stdenv.mkDerivation rec {
  pname = "hyprpaper";
  version = "unstable-2022-07-04";

  src = fetchFromGitHub {
    owner = "hyprwm";
    repo = pname;
    rev = "e15912e9817d79bb988085c88e313fac5ab60940";
    leaveDotGit = true;
    sha256 = "sha256-1P4U6fSaiiUYAvoL8EdFPBbtLh5v/S2RMSuSpbISGFc=";
  };

  nativeBuildInputs = [
    cmake
    pkg-config
    wayland-scanner
    gitMinimal
  ];
```

With this change `hyprpaper` can know which commit it was built.
(Yes I calculated the hash for you, you can always re-calculate the hash again by removing the `sha256` line.)
