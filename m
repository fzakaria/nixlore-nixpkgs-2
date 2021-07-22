From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etc: Rework make-etc.sh
Date: Thu, 22 Jul 2021 11:49:37 +0000
Message-ID: <131035.rc674725000@nixpkgs.nixlore.dev>
In-Reply-To: <131035.rc674690587@nixpkgs.nixlore.dev>
References: <131035@nixpkgs.nixlore.dev> <131035.rc674690587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131035#discussion_r674725000
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/make-etc.sh b/nixos/modules/system/etc/make-etc.sh
> @@ -1,45 +1,57 @@
> [...]
> +# \0-separating the strings ensures **any** character can be part
> +# of any of the fields (since \0 is not a valid character in paths).
> +# shellcheck disable=SC2154
> +readarray -d $'\0' -t entries < <(jq -rj '[.[] | [.source, .target, .mode, .user, .group] | join("\u0000")] | join("\u0000")' < "${entriesPath}")
> +
> +ret=0
> +for ((i = 0; i < ${#entries[@]}; i+=5)); do
> +    src="${entries[$i]}"

Which could potentially be fixed with \0 separated output, but jq doesn't support that in any released version.

Edit: Nvm, you're already doing that with that hack.
