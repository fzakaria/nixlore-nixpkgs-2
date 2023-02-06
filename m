From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.bambi: init at 0.9.3
Date: Mon, 06 Feb 2023 21:45:30 +0000
Message-ID: <210578.rc1097953662@nixpkgs.nixlore.dev>
In-Reply-To: <210578.patch.6015dbe73185@nixpkgs.nixlore.dev>
References: <210578@nixpkgs.nixlore.dev> <210578.patch.6015dbe73185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210578#discussion_r1097953662
X-GitHub-Login: SuperSandro2000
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

Did you consider adding it?
