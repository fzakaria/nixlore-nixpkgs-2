From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.black: 21.5b1 -> 21.6b0
Date: Sun, 13 Jun 2021 17:42:02 +0000
Message-ID: <126642.rc650556097@nixpkgs.nixlore.dev>
In-Reply-To: <126642.rc650509000@nixpkgs.nixlore.dev>
References: <126642@nixpkgs.nixlore.dev> <126642.rc650509000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126642#discussion_r650556097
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

It's the only way I was able to get tests to pass (see the linked issue in the description). The failure was `OSError: AF_UNIX path too long` relating to the temporary directory, which by default is `/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-python3.8-black-21.5b1.drv-0/tmpov34r68o`.  I know you can also use `/tmp` to access the temp folder on macOS, so I tried this and it worked.

That said maybe there's a better way to resolve this.
