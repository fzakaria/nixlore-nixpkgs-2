From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: Fix shellcheck lint
Date: Sun, 14 Nov 2021 03:01:49 +0000
Message-ID: <145830.rc748790980@nixpkgs.nixlore.dev>
In-Reply-To: <145830@nixpkgs.nixlore.dev>
References: <145830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145830#discussion_r748790980
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/keen4/builder.sh b/pkgs/games/keen4/builder.sh
> @@ -1,10 +1,13 @@
> [...]
> -mkdir -p $out/share/keen4
> -unzip -j $dist -d $out/share/keen4
> +# shellcheck source=/dev/null
> +source "${stdenv:?}"/setup
> 
> -mkdir -p $out/bin
> -cat > $out/bin/keen4 <<EOF
> +mkdir -p "${out:?}"/share/keen4

We might want to use `set -o nounset` instead, what do you think?
