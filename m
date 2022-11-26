From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.aioquic: fix build
Date: Sat, 26 Nov 2022 14:00:17 +0000
Message-ID: <203043.rc1032791380@nixpkgs.nixlore.dev>
In-Reply-To: <203043.patch.26efe9da92e0@nixpkgs.nixlore.dev>
References: <203043@nixpkgs.nixlore.dev> <203043.patch.26efe9da92e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203043#discussion_r1032791380
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioquic/default.nix b/pkgs/development/python-modules/aioquic/default.nix
> @@ -17,6 +18,19 @@ buildPythonPackage rec {
> [...]
>  
> +  patches = [
> +    # This patch is here because it's required by the next patch.
> +    (fetchpatch {
> +      url = "https://github.com/aiortc/aioquic/commit/3930580b50831a034d21ee4689362188b21a4d6a.patch";
> +      hash = "sha256-XjhyajDawN/G1nPtkMbNe66iJCo76UpdA7PqwtxO5ag=";
> +    })
> +    # Fixes test failure due pyopenssl==22

```suggestion
    # https://github.com/aiortc/aioquic/pull/349, fixes test failure due pyopenssl==22
```
