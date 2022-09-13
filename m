From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Tue, 13 Sep 2022 21:30:54 +0000
Message-ID: <189539.rc970099107@nixpkgs.nixlore.dev>
In-Reply-To: <189539.rc970001154@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.rc970001154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r970099107
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh
> @@ -0,0 +1,32 @@
> [...]
> +
> +    while IFS=" " read -ra bin; do
> +        mkdir -p "$out/bin"
> +        makeWrapper @hostNode@ "$out/bin/${bin[0]}" --add-flags "$packageOut/${bin[1]}"
> +    done < <(@jq@ --raw-output '(.bin | type) as $typ | if $typ == "string" then
> +        .name + " " + .bin
> +        elif $typ == "object" then .bin | to_entries | map(.key + " " + .value) | join("\n")
> +        else "invalid type " + $typ | halt_error end' package.json)

Good point, I'll definitely add this.
