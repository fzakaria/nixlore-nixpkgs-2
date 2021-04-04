From: "afontaine" <afontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Sun, 04 Apr 2021 21:35:16 +0000
Message-ID: <112477.rc606856616@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc605917075@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc605917075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r606856616
X-GitHub-Login: afontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/mix-release.nix b/pkgs/development/beam-modules/mix-release.nix
> @@ -0,0 +1,102 @@
> [...]
> +  fixupPhase = ''
> +    runHook preFixup
> +    rm $out/bin/${pname}.bat # windows file
> +    # contains secrets and should not be in the nix store
> +    # TODO document how to handle RELEASE_COOKIE
> +    # secrets should not be in the nix store.
> +    # This is only used for connecting multiple nodes
> +    rm $out/releases/COOKIE

Yep, it was more an exercise in testing out `mixRelease` than packaging it officially :wink:

Thanks for adding those checks, and making this awesome PR! I will be trying to package a phoenix app with it pretty soon :grin:
