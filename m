From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleek: init at 1.3.1
Date: Wed, 26 Apr 2023 20:07:30 +0000
Message-ID: <225175.rc1178344483@nixpkgs.nixlore.dev>
In-Reply-To: <225175.rc1163242301@nixpkgs.nixlore.dev>
References: <225175@nixpkgs.nixlore.dev> <225175.rc1163242301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225175#discussion_r1178344483
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/sleek/default.nix b/pkgs/applications/office/sleek/default.nix
> @@ -0,0 +1,71 @@
> +{ mkYarnPackage
> +, fetchFromGitHub
> +, electron_18
> +, wrapGAppsHook
> +, lib
> +}:
> +
> +mkYarnPackage rec {

mkYarnPackage falls internally back to IFD. We should probably disable that for nixpkgs. Please see other packages how to provide the package.json.
