From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plausible, nixos/plausible: Default to listen on localhost.
Date: Thu, 22 Jul 2021 00:32:47 +0000
Message-ID: <130297.rc674430091@nixpkgs.nixlore.dev>
In-Reply-To: <130297.rc671598026@nixpkgs.nixlore.dev>
References: <130297@nixpkgs.nixlore.dev> <130297.rc671598026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130297#discussion_r674430091
X-GitHub-Login: nh2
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

> Why is the $ included?

`$` matches the end of the line. That is required so that empty lines are matched as indicated in the comment (`...,, empty, ...`).

Example input `testfile`:

```
empty line below

empty line above
```

`grep -v -E '^(#|[[:space:]]+)' testfile` outputs:

```
empty line below

empty line above
```

so it fails to grep away the empty line. But `grep -v -E '^(#|$|[[:space:]]+)' testfile` works as expected:

```
empty line below
empty line above

```

> why is the + before the bracket. Don't you want to say if the line starts with one or or these three characters.

`[[:space:]]+` means "at least one space".

Let me know if all is answered, happy to detail more.
