From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update ledger-autosync to 1.0.3
Date: Sat, 26 Jun 2021 16:07:00 +0000
Message-ID: <128203.rc659185246@nixpkgs.nixlore.dev>
In-Reply-To: <128203.patch.fe090d4c1348@nixpkgs.nixlore.dev>
References: <128203@nixpkgs.nixlore.dev> <128203.patch.fe090d4c1348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128203#discussion_r659185246
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/ledger-autosync/default.nix b/pkgs/applications/office/ledger-autosync/default.nix
> @@ -46,8 +51,11 @@ python3Packages.buildPythonApplication rec {
> [...]
>    checkInputs = with python3Packages; [ ledger hledger nose mock ];
> +
> +  # Disable some non-passing tests:
> +  # https://github.com/egh/ledger-autosync/issues/127
>    checkPhase = ''
> -    nosetests -a generic -a ledger -a hledger
> +    pytest -k 'not test_payee_match and not test_args_only'
>    '';

Use pytestCheckHook instead.
