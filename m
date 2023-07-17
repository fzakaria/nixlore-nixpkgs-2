From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] installShellFiles: ensure shell completion has more than 256 bytes
Date: Mon, 17 Jul 2023 15:54:03 +0000
Message-ID: <239587.rc1265574245@nixpkgs.nixlore.dev>
In-Reply-To: <239587.patch.743bac741806@nixpkgs.nixlore.dev>
References: <239587@nixpkgs.nixlore.dev> <239587.patch.743bac741806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239587#discussion_r1265574245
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

`--size` looks like this is going to do something relevant with this flag. I would suggest changing this to `--size-check` or something to make it more clear that this is only a sanity check for files.
