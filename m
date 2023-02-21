From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hardening flags: add `FORTIFY_SOURCE=3` support
Date: Tue, 21 Feb 2023 00:07:34 +0000
Message-ID: <212498.rc1112401334@nixpkgs.nixlore.dev>
In-Reply-To: <212498.rc1112384193@nixpkgs.nixlore.dev>
References: <212498@nixpkgs.nixlore.dev> <212498.rc1112384193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212498#discussion_r1112401334
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/add-hardening.sh b/pkgs/build-support/cc-wrapper/add-hardening.sh
> @@ -12,8 +12,17 @@ done
> [...]
>  
> +# make fortify and fortify3 mutually exclusive
> +if [[ -z "${hardeningEnableMap[fortify3]-}" ]]; then
> +  unset -v "hardeningEnableMap['fortify']"
> +fi
> +
>  if (( "${NIX_DEBUG:-0}" >= 1 )); then
>    declare -a allHardeningFlags=(fortify stackprotector pie pic strictoverflow format)

Yes probably I think the first time I scanned this I assumed it was another default setting, not just debugging output.
