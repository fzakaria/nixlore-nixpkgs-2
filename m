From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.aioquic: fix build
Date: Sat, 26 Nov 2022 12:06:09 +0000
Message-ID: <203043.rc1032779658@nixpkgs.nixlore.dev>
In-Reply-To: <203043.patch.26efe9da92e0@nixpkgs.nixlore.dev>
References: <203043@nixpkgs.nixlore.dev> <203043.patch.26efe9da92e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203043#discussion_r1032779658
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioquic/default.nix b/pkgs/development/python-modules/aioquic/default.nix
> @@ -17,6 +18,19 @@ buildPythonPackage rec {
> [...]
> +    (fetchpatch {
> +      url = "https://github.com/aiortc/aioquic/commit/3930580b50831a034d21ee4689362188b21a4d6a.patch";
> +      hash = "sha256-XjhyajDawN/G1nPtkMbNe66iJCo76UpdA7PqwtxO5ag=";
> +    })
> +    # Fixes test failure due pyopenssl==22
> +    (assert lib.versions.major pyopenssl.version == "22"; fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/aiortc/aioquic/pull/349.patch";
> +      hash = "sha256-AjW+U9DpNXgA5yqKkWnx0OYpY2sZR9KIdQ3pSzxU+uY=";

The PR isn't merged yet so the patch can still change. Use the commit-specific patch instead
