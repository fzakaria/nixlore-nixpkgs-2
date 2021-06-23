From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/setup.sh: Add version check to setup script
Date: Wed, 23 Jun 2021 15:18:25 +0000
Message-ID: <108102.rc657208996@nixpkgs.nixlore.dev>
In-Reply-To: <108102.rc656991843@nixpkgs.nixlore.dev>
References: <108102@nixpkgs.nixlore.dev> <108102.rc656991843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108102#discussion_r657208996
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1,6 +1,12 @@
>  set -eu
>  set -o pipefail
>  
> +if [ -n "${BASH_VERSINFO-}" ] && [ "${BASH_VERSINFO-}" -lt 4 ]; then

In this case, we still need to support zsh which will not have BASH_VERSINFO set. I guess we could do `${BASH_VERSINFO:5}`, but that's kind of weird.
