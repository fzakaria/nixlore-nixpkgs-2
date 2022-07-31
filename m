From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] indi: update and fix dependencies
Date: Sun, 31 Jul 2022 05:20:02 +0000
Message-ID: <176839.rc933927169@nixpkgs.nixlore.dev>
In-Reply-To: <176839.patch.31291f01a263@nixpkgs.nixlore.dev>
References: <176839@nixpkgs.nixlore.dev> <176839.patch.31291f01a263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176839#discussion_r933927169
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/astronomy/indilib/default.nix b/pkgs/development/libraries/science/astronomy/indilib/default.nix
> @@ -38,19 +40,30 @@ stdenv.mkDerivation rec {
> [...]
> +  postPatch = ''
> +    for f in drivers/*/*.rules;
> +    do
> +      substituteInPlace $f \
> +        --replace "/lib/udev/rules.d" "lib/udev/rules.d" \
> +        --replace "/etc/udev/rules.d" "lib/udev/rules.d" \
> +        --replace "/lib/firmware" "lib/firmware" \
> +        --replace "/bin/sh" "${bash}/bin/sh"

This is already set up by NixOS (see [here](https://github.com/NixOS/nixpkgs/blob/b2544f1301520be456fc33d296e6c9a5f6126391/nixos/modules/config/shells-environment.nix#L137)) -- was this required? (It shouldn't be.)
