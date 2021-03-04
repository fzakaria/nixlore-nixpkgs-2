From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deluge: shut up ngettext error on webui start
Date: Thu, 04 Mar 2021 11:48:04 +0000
Message-ID: <115055.rc587403862@nixpkgs.nixlore.dev>
In-Reply-To: <115055.patch.1ce4c7ad9d75@nixpkgs.nixlore.dev>
References: <115055@nixpkgs.nixlore.dev> <115055.patch.1ce4c7ad9d75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115055#discussion_r587403862
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/deluge/default.nix b/pkgs/applications/networking/p2p/deluge/default.nix
> @@ -10,28 +20,58 @@ pythonPackages.buildPythonPackage rec {
> [...]
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/deluge-torrent/deluge/commit/d6c96d629183e8bab2167ef56457f994017e7c85.patch";
> +      sha256 = "sha256-slGMt2bgp36pjDztJUXFeZNbzdJsus0s9ARRD6IpNUw=";
> +      name = "fix_ngettext_warning.patch";
> +    })
> +  ] ++ lib.optional pythonPackages.isPy38 (fetchpatch {

Does this break anything on other python versions? If not we shouldn't apply this conditionally to prevent bitrot.
