From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fulcio: 0.1.1 -> 0.2.0
Date: Wed, 16 Mar 2022 19:17:32 +0000
Message-ID: <164442.rc828363927@nixpkgs.nixlore.dev>
In-Reply-To: <164442.rc828357987@nixpkgs.nixlore.dev>
References: <164442@nixpkgs.nixlore.dev> <164442.rc828357987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164442#discussion_r828363927
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fulcio/default.nix b/pkgs/tools/security/fulcio/default.nix
> @@ -2,33 +2,61 @@
> [...]
> +    "-X github.com/sigstore/fulcio/cmd/app.gitVersion=v${version}"
> +    "-X github.com/sigstore/fulcio/cmd/app.gitTreeState=clean"
> +  ];
> +
> +  # ldflags based on metadata from git and source
> +  preBuild = ''
> +    ldflags+=" -X github.com/sigstore/fulcio/cmd/app.gitCommit=$(cat COMMIT)"
> +    ldflags+=" -X github.com/sigstore/fulcio/cmd/app.buildDate=$(cat SOURCE_DATE_EPOCH)"

Nice, I opened the Makefile but I somehow missed it.

Time for a beer :beer: I'm guessing, sorry for the noise.
