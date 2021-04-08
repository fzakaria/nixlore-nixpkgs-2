From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Thu, 08 Apr 2021 10:53:33 +0000
Message-ID: <112477.rc609568206@nixpkgs.nixlore.dev>
In-Reply-To: <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r609568206
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/mix-release.nix b/pkgs/development/beam-modules/mix-release.nix
> @@ -0,0 +1,106 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  fixupPhase = ''
> +    runHook preFixup
> +    if [ -e "$out/bin/${pname}" ]; then # absent in special cases, i.e. elixir-ls
> +      rm "$out/bin/${pname}.bat" # windows file

Doesn't necessarily exist even if `$out/bin/${pname}` does
