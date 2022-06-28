From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: add a helper script for the options doc conversion
Date: Tue, 28 Jun 2022 21:20:31 +0000
Message-ID: <179483.rc908961849@nixpkgs.nixlore.dev>
In-Reply-To: <179483.rc908950843@nixpkgs.nixlore.dev>
References: <179483@nixpkgs.nixlore.dev> <179483.rc908950843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179483#discussion_r908961849
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/mdize-module.sh b/maintainers/scripts/mdize-module.sh
> @@ -0,0 +1,69 @@
> [...]
> +new_options=$(build-options-json)
> +
> +
> +! cmp -s {$old_options,$new_options}/share/doc/nixos/options.json && {
> +    diff -U10 \
> +        <(jq . <$old_options/share/doc/nixos/options.json) \
> +        <(jq . <$new_options/share/doc/nixos/options.json) \
> +        | delta

yeah, turns out i'm an idiot and merged the regex that applied `mdDoc` into the big perl call incorrectly :facepalm: now we get `inline_html` md blocks for `qemu-vm.nix`, which also isn't great. needs work.
