From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.bambi: init at 0.9.3
Date: Tue, 07 Feb 2023 03:02:22 +0000
Message-ID: <210578.rc1098126441@nixpkgs.nixlore.dev>
In-Reply-To: <210578.rc1097953662@nixpkgs.nixlore.dev>
References: <210578@nixpkgs.nixlore.dev> <210578.rc1097953662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210578#discussion_r1098126441
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bambi/default.nix b/pkgs/development/python-modules/bambi/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  preCheck = ''export HOME=$(mktemp -d)'';
> +
> +  nativeCheckInputs = [ graphviz pytestCheckHook ];
> +  disabledTests = [
> +    # attempt to fetch data:
> +    "test_data_is_copied"
> +    "test_predict_offset"
> +    # require blackjax (not in Nixpkgs), numpyro, and jax:

Done in https://github.com/NixOS/nixpkgs/pull/215047.
