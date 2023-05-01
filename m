From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python.pkgs.jinja2: fix build of both python and documentation
Date: Mon, 01 May 2023 07:12:11 +0000
Message-ID: <229204.r1407408509@nixpkgs.nixlore.dev>
In-Reply-To: <229204@nixpkgs.nixlore.dev>
References: <229204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229204#pullrequestreview-1407408509
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

All these `enableDocumentation` flags need to be removed from `python-modules`. I don't know when they got in, but this leads to multiple versions of the same package in one closure which is problematic. We *cannot* have multiple versions of packages inside `python-packages.nix`.

If we want to build docs in a reliable way, without causing this problem (which happens because you want to avoid infinite recursion) we should build the docs in separate derivations.
