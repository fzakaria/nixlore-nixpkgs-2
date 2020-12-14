From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: skip dynamic linker for static binaries
Date: Mon, 14 Dec 2020 19:08:55 +0000
Message-ID: <106908.rc542660285@nixpkgs.nixlore.dev>
In-Reply-To: <106908.patch.ccfd26ef14ea@nixpkgs.nixlore.dev>
References: <106908@nixpkgs.nixlore.dev> <106908.patch.ccfd26ef14ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106908#discussion_r542660285
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
> @@ -47,6 +48,11 @@ if [[ "${NIX_ENFORCE_PURITY:-}" = 1 && -n "${NIX_STORE:-}"
>              # Our ld is not built with sysroot support (Can we fix that?)
>              :
>          else
> +            if [[ "$p" = -static || "$p" = -static-pie ]]; then

There are a few other flags from the man page like `-Bstatic`, `-dn`, and `-non_shared` may be relevant (I'm not sure if any of them are used in practice though)
