From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackfire: 2.5.2 -> 2.8.0
Date: Thu, 21 Apr 2022 19:02:39 +0000
Message-ID: <169618.rc855510439@nixpkgs.nixlore.dev>
In-Reply-To: <169618.patch.2cbdaf9fbeef@nixpkgs.nixlore.dev>
References: <169618@nixpkgs.nixlore.dev> <169618.patch.2cbdaf9fbeef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169618#discussion_r855510439
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/blackfire/default.nix b/pkgs/development/tools/misc/blackfire/default.nix
> @@ -59,7 +46,58 @@ stdenv.mkDerivation rec {
> [...]
> +        --replace '/var/run' '/run'
> +      runHook postInstall
> +    '';
> +  }
> +else
> +
> +  stdenv.mkDerivation rec {
> +    inherit pname version passthru meta src;

Most of the derivation is the same so I wonder if it would not be nicer to just use a single `mkDerivation` and move the conditional inside `nativeBuildInputs` and `installPhase`. I do not have a strong preference either way, though.
