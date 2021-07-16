From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plausible, nixos/plausible: Default to listen on localhost.
Date: Fri, 16 Jul 2021 11:13:08 +0000
Message-ID: <130297.rc671163706@nixpkgs.nixlore.dev>
In-Reply-To: <130297.patch.1f99f696bdc0@nixpkgs.nixlore.dev>
References: <130297@nixpkgs.nixlore.dev> <130297.patch.1f99f696bdc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130297#discussion_r671163706
X-GitHub-Login: happysalada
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

How about
```
(( FOUND_VM_ARG = 0 ))
```

Which to my knowledge is the recommended way to do arithmetic.
I don't have any strong feelings on this.
