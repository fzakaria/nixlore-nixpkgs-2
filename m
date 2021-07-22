From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plausible, nixos/plausible: Default to listen on localhost.
Date: Thu, 22 Jul 2021 00:42:11 +0000
Message-ID: <130297.rc674432559@nixpkgs.nixlore.dev>
In-Reply-To: <130297.rc671598026@nixpkgs.nixlore.dev>
References: <130297@nixpkgs.nixlore.dev> <130297.rc671598026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130297#discussion_r674432559
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/plausible.nix b/nixos/modules/services/web-apps/plausible.nix
> @@ -195,6 +260,59 @@ in {
> [...]
> +                # In this script we also add an assertion about the absence
> +                # of that file, so we notice when it changes.
> +                pkgs.runCommand "plausible-vm-args" {} ''
> +                  set -eu -o pipefail
> +
> +                  # grep to print all lines that aren't comments, empty, or whitespace.
> +                  FOUND_VM_ARG=0
> +                  grep -v -E '^(#|$|[[:space:]]+)' "${pkgs.plausible}"/releases/*/vm.args || FOUND_VM_ARG=1

It makes sense, thanks!
I knew about the $ but I didn't know it worked the same in a group.
