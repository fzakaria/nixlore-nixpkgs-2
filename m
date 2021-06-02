From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qcelemental: backport upstream patch
Date: Wed, 02 Jun 2021 16:02:37 +0000
Message-ID: <125396.rc644107936@nixpkgs.nixlore.dev>
In-Reply-To: <125396.rc644106259@nixpkgs.nixlore.dev>
References: <125396@nixpkgs.nixlore.dev> <125396.rc644106259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125396#discussion_r644107936
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qcelemental/default.nix b/pkgs/development/python-modules/qcelemental/default.nix
> @@ -14,10 +14,14 @@ buildPythonPackage rec {
>      sha256 = "141vw36fmacj897q26kq2bl9l0d23lyqjfry6q46aa9087dcs7ni";
>    };
>  
> +  # FIXME: Fixed upstream but not released yet. Nevertheless critical for correct behaviour.
> +  # See https://github.com/MolSSI/QCElemental/pull/265
> +  patches = [ ./SearchPath.patch ];

I am afraid this can't be done here. There is an additional change to a file upstream to fix their CI. This file does not exist on the release version and therefore the patch from the PR fails.
