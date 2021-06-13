From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.black: 21.5b1 -> 21.6b0
Date: Sun, 13 Jun 2021 18:11:08 +0000
Message-ID: <126642.rc650559126@nixpkgs.nixlore.dev>
In-Reply-To: <126642.rc650509000@nixpkgs.nixlore.dev>
References: <126642@nixpkgs.nixlore.dev> <126642.rc650509000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126642#discussion_r650559126
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/black/default.nix b/pkgs/development/python-modules/black/default.nix
> @@ -36,6 +40,11 @@ buildPythonPackage rec {
>    preCheck = ''
>      export PATH="$PATH:$out/bin"
>  
> +    # Work around https://github.com/psf/black/issues/2105
> +    if [[ "${lib.boolToString(stdenv.isDarwin)}" == "true" ]]; then
> +      export TMPDIR="/tmp"

Found another issue within the Nix ecosystem that ended up using the same solution: https://github.com/Mic92/sops-nix/pull/15
