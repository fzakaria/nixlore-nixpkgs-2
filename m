From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Waf: refactor
Date: Mon, 07 Aug 2023 09:16:51 +0000
Message-ID: <243758.rc1285602523@nixpkgs.nixlore.dev>
In-Reply-To: <243758.rc1285384261@nixpkgs.nixlore.dev>
References: <243758@nixpkgs.nixlore.dev> <243758.rc1285384261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243758#discussion_r1285602523
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/waf/setup-hook.sh b/pkgs/development/tools/build-managers/waf/setup-hook.sh
> @@ -38,15 +42,11 @@ wafConfigurePhase() {
> [...]
> -fi
> -
>  wafBuildPhase () {
>      runHook preBuild
>  
>      # set to empty if unset
> -    : ${wafFlags=}
> +    : "${wafFlags=}"

Shellcheck complained about the previous form.
