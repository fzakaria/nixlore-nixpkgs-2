From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: fix flag handling
Date: Sun, 11 Jun 2023 20:15:21 +0000
Message-ID: <148279.rc1225917163@nixpkgs.nixlore.dev>
In-Reply-To: <148279.patch.40fbc979883a@nixpkgs.nixlore.dev>
References: <148279@nixpkgs.nixlore.dev> <148279.patch.40fbc979883a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148279#discussion_r1225917163
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
> @@ -166,11 +166,11 @@ makeShellWrapper() {
> [...]
>              n=$((n + 1))
> -            flagsBefore="$flagsBefore $flags"
> +            flagsBefore="${flagsBefore-} $flags"
>          elif [[ "$p" == "--append-flags" ]]; then
>              flags="${params[$((n + 1))]}"
>              n=$((n + 1))
> -            flagsAfter="$flagsAfter $flags"
> +            flagsAfter="${flagsAfter-} $flags"

added these two because i think they would cause issues too
