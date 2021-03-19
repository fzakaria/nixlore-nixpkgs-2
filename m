From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nncp: 5.3.3 -> 6.2.0
Date: Fri, 19 Mar 2021 09:31:43 +0000
Message-ID: <99304.rc597527080@nixpkgs.nixlore.dev>
In-Reply-To: <99304.patch.2b16ff345726@nixpkgs.nixlore.dev>
References: <99304@nixpkgs.nixlore.dev> <99304.patch.2b16ff345726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99304#discussion_r597527080
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nncp/default.nix b/pkgs/tools/misc/nncp/default.nix
> @@ -9,24 +10,29 @@
> [...]
> -    "PREFIX=${placeholder "out"}"
> -    "CFGPATH=/etc/nncp.hjson"
> -    "SENDMAIL=/run/wrappers/bin/sendmail"
> -  ];
> +  installPhase = ''
> +    export PREFIX=$out
> +    rm -f INSTALL # work around case insensitivity
> +    redo install

https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
