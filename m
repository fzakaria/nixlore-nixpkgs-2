From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: improve build phases output
Date: Mon, 25 Sep 2023 23:08:02 +0000
Message-ID: <257229.rc1336464578@nixpkgs.nixlore.dev>
In-Reply-To: <257229.patch.288756e6017c@nixpkgs.nixlore.dev>
References: <257229@nixpkgs.nixlore.dev> <257229.patch.288756e6017c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257229#discussion_r1336464578
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1558,6 +1547,7 @@ genericBuild() {
>              configurePhase ${preBuildPhases[*]:-} buildPhase checkPhase \
>              ${preInstallPhases[*]:-} installPhase ${preFixupPhases[*]:-} fixupPhase installCheckPhase \
>              ${preDistPhases[*]:-} distPhase ${postPhases[*]:-}";
> +        echo "phases: $phases" | tr -s ' '

This also shows the phases which have been disabled with `dontX` because the `dontX` logic is done in the `for curPhase` loop
