From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] installShellFiles: ensure shell completion has more than 256 bytes
Date: Mon, 17 Jul 2023 15:55:12 +0000
Message-ID: <239587.rc1265575660@nixpkgs.nixlore.dev>
In-Reply-To: <239587.rc1265574245@nixpkgs.nixlore.dev>
References: <239587@nixpkgs.nixlore.dev> <239587.rc1265574245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239587#discussion_r1265575660
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/install-shell-files.sh b/pkgs/build-support/setup-hooks/install-shell-files.sh
> @@ -122,6 +122,17 @@ installShellCompletion() {
> [...]
> +                    echo 'installShellCompletion: error: --size flag expected an argument' >&2
> +                    return 1
> +                }
> +                continue;;
> +            --size=*)
> +                # treat `--size=foo` the same as `--size foo`
> +                size=${arg#--size=}
> +                continue;;

But instead of this, could we have a smarter check instead? Something that validates that the `manpage` is in the correct format for example? Could we run `troff` in some kinda of check mode and exit if it fails?
