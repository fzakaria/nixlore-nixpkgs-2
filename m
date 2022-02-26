From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spdx-license-list-data: make all formats available
Date: Sat, 26 Feb 2022 14:14:03 +0000
Message-ID: <161958.rc815315172@nixpkgs.nixlore.dev>
In-Reply-To: <161958.rc815313211@nixpkgs.nixlore.dev>
References: <161958@nixpkgs.nixlore.dev> <161958.rc815313211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161958#discussion_r815315172
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/spdx-license-list-data/default.nix b/pkgs/data/misc/spdx-license-list-data/default.nix
> @@ -2,28 +2,45 @@
> [...]
>    installPhase = ''
>      runHook preInstall
>  
> -    install -vDt $out/json json/licenses.json
> +    mkdir -pv $out
> +    for t in $_types
> +    do
> +      _outpath=$(eval echo "\$$t")

Right! Thanks
