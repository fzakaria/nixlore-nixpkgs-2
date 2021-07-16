From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plausible, nixos/plausible: Default to listen on localhost.
Date: Fri, 16 Jul 2021 14:32:03 +0000
Message-ID: <130297.rc671302049@nixpkgs.nixlore.dev>
In-Reply-To: <130297.rc671163706@nixpkgs.nixlore.dev>
References: <130297@nixpkgs.nixlore.dev> <130297.rc671163706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130297#discussion_r671302049
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/plausible.nix b/nixos/modules/services/web-apps/plausible.nix
> @@ -291,8 +291,23 @@ in {
> [...]
> +                # of that file, so we notice when it changes.
>                  pkgs.runCommand "plausible-vm-args" {} ''
>                    set -eu -o pipefail
> +
> +                  # grep to print all lines that aren't comments, empty, or whitespace.
> +                  FOUND_VM_ARG=0
> +                  grep -v -E '^(#|$|[[:space:]]+)' "${pkgs.plausible}"/releases/*/vm.args || FOUND_VM_ARG=1
> +                  if [ "$FOUND_VM_ARG" -eq 0 ]; then

That's right, however I am not doing arithmetic. Just normal exit code handling, for which it is common to use strings. For example `$?` also works that way.
