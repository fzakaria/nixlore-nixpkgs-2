From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: Provide an update script.
Date: Sat, 09 Jul 2022 09:12:52 +0000
Message-ID: <180827.rc917246101@nixpkgs.nixlore.dev>
In-Reply-To: <180827.rc917245761@nixpkgs.nixlore.dev>
References: <180827@nixpkgs.nixlore.dev> <180827.rc917245761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180827#discussion_r917246101
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/update.sh b/pkgs/development/interpreters/php/update.sh
> @@ -0,0 +1,6 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -I nixpkgs=../../../../ -i bash -p wget jq
> +
> +src=$(wget -qO- "https://www.php.net/releases/active" | jq '[ .[] | to_entries | map( { (.key): {version: .value.version, hash: .value.source[0].sha256, filename: .value.source[0].filename} } ) | add] | add')

It's not finished yet, I need to convert hashes to sri hashes. I will definitely do that as soon as I found how to execute a shell command in jq.
