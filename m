From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Sat, 27 Mar 2021 13:19:53 +0000
Message-ID: <112477.rc602718539@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc602702880@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc602702880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r602718539
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/mix-release.nix b/pkgs/development/beam-modules/mix-release.nix
> @@ -0,0 +1,92 @@
> [...]
> +    runHook preInstall
> +
> +    mix release --no-deps-check --path "$out"
> +
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''

There is one hard part about using fixup. We need to not forget to run the steps that are necessary in fixup ourselves.
As far as I understand it, it's just a matter of using patchShebangs.
The other steps being stripping and patchelf. We do not strip and I don't know what patchelf is doing. So I will just use patchShebangs. Let me know if something else should be run in fixupPhase.

As for the ROOTDIR thing, it seems correct, however since we are not sure about it, how about leaving it in the postFixupPhase for those who are willing to experiment. I've check the official doc and that ROOT_DIR var isn't mentioned, so I would personally not like to depend on it
https://hexdocs.pm/mix/master/Mix.Tasks.Release.html
