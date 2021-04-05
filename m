From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Mon, 05 Apr 2021 03:34:37 +0000
Message-ID: <112477.rc606902704@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc606373085@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc606373085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r606902704
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/mix-release.nix b/pkgs/development/beam-modules/mix-release.nix
> @@ -0,0 +1,109 @@
> [...]
> +  '';
> +
> +  fixupPhase = ''
> +    runHook preFixup
> +    # windows file
> +    # does not exist in special cases, i.e. elixir-ls
> +    if [ -e "$out/bin/${pname}" ]; then
> +      rm -f "$out/bin/${pname}.bat"

Look good.
