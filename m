From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Source highlighting updates
Date: Sat, 11 Sep 2021 11:23:51 +0000
Message-ID: <137365.rc706601008@nixpkgs.nixlore.dev>
In-Reply-To: <137365.rc706595665@nixpkgs.nixlore.dev>
References: <137365@nixpkgs.nixlore.dev> <137365.rc706595665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137365#discussion_r706601008
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/source-highlight/default.nix b/pkgs/tools/text/source-highlight/default.nix
> @@ -9,6 +9,15 @@ stdenv.mkDerivation rec {
> [...]
> +      sha256 = "1wnj0jmkmrwjww7qk9dvfxh8h06jdn7mi8v2fvwh95b6x87z5l47";
> +      excludes = [ "ChangeLog" ];
> +    })
> +  ];
> +
>    # source-highlight uses it's own binary to generate documentation.
>    # During cross-compilation, that binary was built for the target
>    # platform architecture, so it can't run on the build host.

Oh, great catch on `patchPhase`! Updated the change to use `postPatch`. I think `patchPhase` is unconditional and always calls `postPatch` if that is defined.
