From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.hap-python: 4.6.0 -> 4.7.0
Date: Sat, 08 Jul 2023 09:51:02 +0000
Message-ID: <238611.rc1257201831@nixpkgs.nixlore.dev>
In-Reply-To: <238611.patch.7f00f80a34cc@nixpkgs.nixlore.dev>
References: <238611@nixpkgs.nixlore.dev> <238611.patch.7f00f80a34cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238611#discussion_r1257201831
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hap-python/default.nix b/pkgs/development/python-modules/hap-python/default.nix
> @@ -16,15 +16,15 @@
> [...]
>    disabled = pythonOlder "3.6";
>  
>    src = fetchFromGitHub {
>      owner = "ikalchev";
>      repo = "HAP-python";
> -    rev = "refs/tags/v${version}";
> +    rev = "refs/tags/${version}";
>      hash = "sha256-fAJB1gk8zTS/mW5KzWr3z26qctZc/EQlk//WM1Xwpl0=";

This update is broken. Note how the hash didn't change. I suspect the upstream repo tagged incorrectly at first, then deleted and retagged after this update, because the upstream tag has the correct source now.
