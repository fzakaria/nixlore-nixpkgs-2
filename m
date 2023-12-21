From: "phlip9" <phlip9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sgx-sdk: 2.16 -> 2.21
Date: Thu, 21 Dec 2023 12:27:23 +0000
Message-ID: <254845.rc1434010315@nixpkgs.nixlore.dev>
In-Reply-To: <254845.rc1429873067@nixpkgs.nixlore.dev>
References: <254845@nixpkgs.nixlore.dev> <254845.rc1429873067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254845#discussion_r1434010315
X-GitHub-Login: phlip9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgx/psw/default.nix b/pkgs/os-specific/linux/sgx/psw/default.nix
> @@ -131,6 +131,31 @@ stdenv.mkDerivation rec {
> [...]
> +    # Only strip the host libraries. If we don't strip, we accidentally pull in
> +    # `gcc`...
> +    #
> +    # We need to avoid stripping the enclave ".signed.so" files, since that
> +    # would modify the enclave measurement (hash).
> +    #
> +    # TODO(phlip9): put the enclave libraries in a separate directory or tell
> +    # strip to ignore all "*.signed.so".

Went with the second approach here: move the enclaves to a $TMPDIR during fixup, then move them back afterwards. Should be significantly more robust.
