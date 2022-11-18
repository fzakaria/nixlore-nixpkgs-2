From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-stage-control: 1.18.3 -> 1.20.0
Date: Fri, 18 Nov 2022 01:27:38 +0000
Message-ID: <200554.rc1025901625@nixpkgs.nixlore.dev>
In-Reply-To: <200554.rc1025814138@nixpkgs.nixlore.dev>
References: <200554@nixpkgs.nixlore.dev> <200554.rc1025814138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200554#discussion_r1025901625
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/open-stage-control/default.nix b/pkgs/applications/audio/open-stage-control/default.nix
> @@ -33,14 +30,19 @@ nodeComposition.package.override rec {
> [...]
> +  installPhase = ''
> +    runHook preInstall
>  
> -  postInstall = ''
> -    # build assets
> -    npm run build
> +    # prune unused deps
> +    npm prune --omit dev $npmFlags

The `npmInstallHook` actually does the prune like that too (it's standard-ish for npm builds), but we needed a custom install phase here anyway for the reasons in the comment above the phase and because the hook doesn't currently respect `npmFlags` for the prune step (although that has been fixed in an open follow-up PR)
