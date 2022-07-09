From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: Provide an update script.
Date: Sat, 09 Jul 2022 09:09:12 +0000
Message-ID: <180827.rc917245761@nixpkgs.nixlore.dev>
In-Reply-To: <180827@nixpkgs.nixlore.dev>
References: <180827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180827#discussion_r917245761
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/update.sh b/pkgs/development/interpreters/php/update.sh
> @@ -0,0 +1,6 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -I nixpkgs=../../../../ -i bash -p wget jq
> +
> +src=$(wget -qO- "https://www.php.net/releases/active" | jq '[ .[] | to_entries | map( { (.key): {version: .value.version, hash: .value.source[0].sha256, filename: .value.source[0].filename} } ) | add] | add')

Why not just pipe it directly to the file at this point?
