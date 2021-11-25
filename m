From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.httplib2: 0.20.1 -> 0.20.3
Date: Thu, 25 Nov 2021 15:11:58 +0000
Message-ID: <147368.rc756971594@nixpkgs.nixlore.dev>
In-Reply-To: <147368.patch.fc6c927e702f@nixpkgs.nixlore.dev>
References: <147368@nixpkgs.nixlore.dev> <147368.patch.fc6c927e702f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147368#discussion_r756971594
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/httplib2/default.nix b/pkgs/development/python-modules/httplib2/default.nix
> @@ -45,12 +39,25 @@ buildPythonPackage rec {
>      pytestCheckHook

When rebasing this ontop of `git merge-base origin/staging origin/master`, I got `ModuleNotFoundError: No module named 'cryptography'` during checkPhase.

Adding `cryptography` to `checkInputs` fixed the build for me.
