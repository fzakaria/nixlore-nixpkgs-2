From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [staging] {cc,binutils}-wrapper: fixes for PIE hardening
Date: Tue, 21 Sep 2021 00:26:13 +0000
Message-ID: <135619.rc712607306@nixpkgs.nixlore.dev>
In-Reply-To: <135619.rc712361591@nixpkgs.nixlore.dev>
References: <135619@nixpkgs.nixlore.dev> <135619.rc712361591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135619#discussion_r712607306
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/add-hardening.sh b/pkgs/build-support/cc-wrapper/add-hardening.sh
> @@ -34,6 +34,16 @@ if (( "${NIX_DEBUG:-0}" >= 1 )); then
>    fi
>  fi
>  
> +# Ensure PIE flags occur before PIC, if applicable
> +if [ "${hardeningEnableMap[pie]-}" = 1 ]; then
> +  if (( "${NIX_DEBUG:-0}" >= 1 )); then echo HARDENING: enabling CFlags -fPIE >&2; fi
> +  hardeningCFlags+=('-fPIE')

Works great!
