From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plausible, nixos/plausible: Default to listen on localhost.
Date: Sat, 17 Jul 2021 02:54:50 +0000
Message-ID: <130297.rc671598026@nixpkgs.nixlore.dev>
In-Reply-To: <130297.patch.1f99f696bdc0@nixpkgs.nixlore.dev>
References: <130297@nixpkgs.nixlore.dev> <130297.patch.1f99f696bdc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130297#discussion_r671598026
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

Not sure I understand the regex. Why is the $ included?
Should it not be `#` and `[[:space:]]` only ?
and also why is the + before the bracket. Don't you want to say if the line starts with one or or these three characters. Just want to make sure I understand.
