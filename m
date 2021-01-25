From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yuzu-mainline: 482 -> 517 && yuzu-ea: init at 1377
Date: Mon, 25 Jan 2021 21:45:52 +0000
Message-ID: <110810.rc564064964@nixpkgs.nixlore.dev>
In-Reply-To: <110810.patch.44f4a61fc762@nixpkgs.nixlore.dev>
References: <110810@nixpkgs.nixlore.dev> <110810.patch.44f4a61fc762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110810#discussion_r564064964
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/yuzu/default.nix b/pkgs/misc/emulators/yuzu/default.nix
> @@ -1,47 +1,28 @@
> [...]
> -    owner = "yuzu-emu";
> -    repo = "yuzu-mainline"; # They use a separate repo for mainline “branch”
> -    rev = "mainline-0-${version}";
> -    sha256 = "1bhkdbhj1dv33qv0np26gzsw65p4z88whjmd6bc7mh2b5lvrjwxm";
> -    fetchSubmodules = true;
> +{ branch ? "mainline", pkgs }:
> +let
> +  inherit (pkgs) libsForQt5 fetchFromGitHub;

```suggestion
  inherit libsForQt5 fetchFromGitHub;
```
