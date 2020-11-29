From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart: Add update script; update versions
Date: Sun, 29 Nov 2020 03:45:33 +0000
Message-ID: <105311.rc532150274@nixpkgs.nixlore.dev>
In-Reply-To: <105311.rc532130039@nixpkgs.nixlore.dev>
References: <105311@nixpkgs.nixlore.dev> <105311.rc532130039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105311#discussion_r532150274
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/dart/update.sh b/pkgs/development/interpreters/dart/update.sh
> @@ -0,0 +1,35 @@
> [...]
> +    [linux-x64]=x86_64-linux
> +    [linux-arm]=armv7l-linux
> +    [linux-arm64]=aarch64-linux
> +)
> +BASE="https://storage.googleapis.com/dart-archive/channels"
> +
> +TMP=sources.tmp.json
> +echo '' > $TMP

If `$TMP` exists, e.g. after a failed update attempt, this will result in appending to a partial result rather than starting with an empty result.
