From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/*: split docs build
Date: Sun, 02 Jan 2022 17:57:14 +0000
Message-ID: <149532.rc777238079@nixpkgs.nixlore.dev>
In-Reply-To: <149532.patch.1511e72b75b4@nixpkgs.nixlore.dev>
References: <149532@nixpkgs.nixlore.dev> <149532.patch.1511e72b75b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149532#discussion_r777238079
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
> @@ -36,6 +59,48 @@ let
> [...]
> +            --argstr release "${config.system.nixos.release}" \
> +            $nixosPath/lib/eval-cacheable-options.nix > $out \
> +            || {
> +              echo -en "\e[1;31m"
> +              echo "cacheable portion of option doc build failed."
> +              echo "usually this means that an option attribute that ends up in documentation (eg"
> +              echo "\`default\` or \`description\`) depends on the restricted module arguments "
> +              echo "\`config\` or \`pkgs\`."

This is a crucial error message that should be actionable.
Please add how to resolve such an error or link to a section in the documentation that explains it.
