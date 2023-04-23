From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vim: Fix install phase parallelism and harden against future failures
Date: Sun, 23 Apr 2023 17:34:24 +0000
Message-ID: <227677.rc1174617263@nixpkgs.nixlore.dev>
In-Reply-To: <227677.rc1174549128@nixpkgs.nixlore.dev>
References: <227677@nixpkgs.nixlore.dev> <227677.rc1174549128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227677#discussion_r1174617263
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/default.nix b/pkgs/applications/editors/vim/default.nix
> @@ -50,6 +50,15 @@ stdenv.mkDerivation {
> [...]
> +    # Prevent bugs in the upstream makefile from silently failing and missing outputs.
> +    # Some of those are build-time requirements for other packages.
> +    for tool in ex xxd vi view; do
> +      if [ ! -e "$out/bin/$tool" ]; then
> +        echo "ERROR: install phase did not install '$tool'."
> +        exit 1
> +      fi
> +    end

oh... duh... how? I guess I got turned around when testing the late change of the for loop.
