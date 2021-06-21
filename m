From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wikidpad: init wikidpad-master-2019-07-31
Date: Mon, 21 Jun 2021 22:50:48 +0000
Message-ID: <127724.rc655753637@nixpkgs.nixlore.dev>
In-Reply-To: <127724.patch.f33d2a56923c@nixpkgs.nixlore.dev>
References: <127724@nixpkgs.nixlore.dev> <127724.patch.f33d2a56923c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127724#discussion_r655753637
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wikidpad/default.nix b/pkgs/applications/misc/wikidpad/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +, python3 # TODO@deliciouslytyped: This is overridden in all-packages to be python37 until upstream
> +          # is fixed; python38 deprecates some functions WikidPad relies on, see: 
> +          # https://github.com/WikidPad/WikidPad/issues/77
> +, wrapGAppsHook
> +, sqlite
> +}: let
> +  python = python.withPackages (p: with p; [ setuptools wxPython_4_1 six]);
> +  src = fetchFromGitHub { inherit (lib.importJSON ./master.json) owner repo rev sha256; };

```suggestion
```
