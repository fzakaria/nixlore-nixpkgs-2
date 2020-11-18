From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Initial implementation of remarkable1 cross-compile
Date: Wed, 18 Nov 2020 02:51:03 +0000
Message-ID: <102503.rc525684807@nixpkgs.nixlore.dev>
In-Reply-To: <102503.patch.77e00150baac@nixpkgs.nixlore.dev>
References: <102503@nixpkgs.nixlore.dev> <102503.patch.77e00150baac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102503#discussion_r525684807
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
> @@ -203,6 +203,36 @@ rec {
> [...]
> +      # =hard. Therefore, we actually mess with add-flags.sh in the
> +      # compiler derivation to set -mfloat-abi based on an environment
> +      # variable (defaulting to hard), and override that variable in
> +      # the kernel.
> +      #
> +      # It would be nice to make modules also automatically have that variable set, but that appears to not be possible.
> +      # float-abi = "hard";
> +      fpu = "neon";

@pl-semiotics Could you clarify how much of an issue this is and what it will affect?
