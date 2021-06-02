From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qcelemental: backport upstream patch
Date: Wed, 02 Jun 2021 16:00:33 +0000
Message-ID: <125396.rc644106259@nixpkgs.nixlore.dev>
In-Reply-To: <125396.patch.9c162827e78a@nixpkgs.nixlore.dev>
References: <125396@nixpkgs.nixlore.dev> <125396.patch.9c162827e78a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125396#discussion_r644106259
X-GitHub-Login: markuskowa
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

Please use `fetchpatch` here pull the diff directly from GitHub instead of adding an explicit patch file to nixpkgs (go to the PR look at the diff and add `.diff` to the URL to get a URL for the patch).
