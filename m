From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yq: fix path to jq
Date: Mon, 16 Nov 2020 22:18:47 +0000
Message-ID: <103737.rc524670151@nixpkgs.nixlore.dev>
In-Reply-To: <103737.patch.4074d4ad98fb@nixpkgs.nixlore.dev>
References: <103737@nixpkgs.nixlore.dev> <103737.patch.4074d4ad98fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103737#discussion_r524670151
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yq/default.nix b/pkgs/development/python-modules/yq/default.nix
> @@ -22,8 +22,13 @@ buildPythonPackage rec {
> [...]
> +
>    postPatch = ''
> -    substituteInPlace test/test.py --replace "expect_exit_codes={0} if sys.stdin.isatty() else {2}" "expect_exit_codes={0}"
> +      substituteInPlace yq/__init__.py --subst-var-by JQ "${lib.getBin pkgs.jq}/bin/jq"
> +      substituteInPlace test/test.py \
> +          --subst-var-by JQ "${lib.getBin pkgs.jq}/bin/jq" \
> +          --replace "expect_exit_codes={0} if sys.stdin.isatty() else {2}" "expect_exit_codes={0}"
>    '';

You can actually replace the variables you have with substitute within the `patches` declaration so you don't really need the postPatch for the JQ substitution.

Example: https://github.com/NixOS/nixpkgs/blob/14f2dc1daf1a1c79a8eac26114924081f980b18f/pkgs/applications/audio/curseradio/default.nix#L20-L25
