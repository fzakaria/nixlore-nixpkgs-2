From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Elixir configuration settings format
Date: Mon, 28 Feb 2022 17:51:02 +0000
Message-ID: <119049.rc816119204@nixpkgs.nixlore.dev>
In-Reply-To: <119049.patch.39fb17a7ed0e@nixpkgs.nixlore.dev>
References: <119049@nixpkgs.nixlore.dev> <119049.patch.39fb17a7ed0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119049#discussion_r816119204
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -147,4 +156,202 @@ rec {
> [...]
> +      attrsOf (attrsOf (valueType));
> +
> +      lib =
> +        let
> +          mkRaw = value: {
> +            inherit value;
> +            _elixirType = "raw";
> +          };

These don't really work great if the resulting configuration wants to be inspected, which I see you're doing [in the Mobilizon PR](https://github.com/NixOS/nixpkgs/pull/119132/files#diff-4dbdbfee94cc4ffca39c0c895da29dad5404b63dafe308f915ef15a1adbda24eR212). Once you allow setting raw values, this kind of breaks down, meaning that resulting configuration in general can't be inspected anymore by Nix.

A similar problem exists for `mkTuple` and `mkMap`, because people would have to manually access the internal `.value` attribute to get to the actual value
