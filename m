From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vlang: use shipped Makefile instead of custom buildPhase
Date: Wed, 11 Aug 2021 14:42:20 +0000
Message-ID: <128527.rc686899925@nixpkgs.nixlore.dev>
In-Reply-To: <128527.patch.f713f6cb0572@nixpkgs.nixlore.dev>
References: <128527@nixpkgs.nixlore.dev> <128527.patch.f713f6cb0572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128527#discussion_r686899925
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/vlang/default.nix b/pkgs/development/compilers/vlang/default.nix
> @@ -25,16 +23,15 @@ stdenv.mkDerivation rec {
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  makeFlags = [
> +    "local=1"
> +    "VC=${vc}"
> +    # vlang seems to want to write to $HOME/.vmodules , so lets give
> +    # it a writable HOME
> +    "HOME=/tmp"

```suggestion
    "HOME=$TMPDIR"
```
