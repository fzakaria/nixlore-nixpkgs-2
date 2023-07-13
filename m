From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] texlive: generate bin containers from tlpdb
Date: Thu, 13 Jul 2023 20:11:38 +0000
Message-ID: <225503.rc1263010765@nixpkgs.nixlore.dev>
In-Reply-To: <225503.rc1261762274@nixpkgs.nixlore.dev>
References: <225503@nixpkgs.nixlore.dev> <225503.rc1261762274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225503#discussion_r1263010765
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/make-bin-containers.sh b/pkgs/tools/typesetting/tex/texlive/make-bin-containers.sh
> @@ -0,0 +1,62 @@
> [...]
> +loadables="${loadables%/bin/bash}/lib/bash"
> +enable -f "$loadables/realpath" realpath
> +mkdir -p "$out/bin"
> +
> +# find interpreters
> +export interpPerl="$(command -v perl)"
> +export interpJava="$(command -v java || :)"
> +export interpWish="$(command -v wish || :)"

Thanks! I always get the paths wrong, and I even consulted `patchSheBangs` at some point. Very easy fix, luckily.
