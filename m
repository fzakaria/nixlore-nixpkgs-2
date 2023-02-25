From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] python310Packages.napari: add missing inputs
Date: Sat, 25 Feb 2023 14:08:55 +0000
Message-ID: <218077.rc1117929736@nixpkgs.nixlore.dev>
In-Reply-To: <218077.rc1117906091@nixpkgs.nixlore.dev>
References: <218077@nixpkgs.nixlore.dev> <218077.rc1117906091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218077#discussion_r1117929736
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/napari-console/default.nix b/pkgs/development/python-modules/napari-console/default.nix
> @@ -1,29 +1,50 @@
> [...]
> +  disabled = pythonOlder "3.8";
> +
>    src = fetchFromGitHub {
>      owner = "napari";
>      repo = pname;
> -    rev = "v${version}";
> -    sha256 = "sha256-aVdYOzkZ+dqB680oDjNCg6quXU+QgUZI09E/MSTagyA=";
> +    rev = "refs/tags/v${version}";

This helps to avoid branch/tag confusion and make the automated update approaches run smoother.
