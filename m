From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] portmod: init at 2.0_beta7
Date: Tue, 13 Oct 2020 15:41:21 +0000
Message-ID: <98093.rc504057860@nixpkgs.nixlore.dev>
In-Reply-To: <98093.patch.aa442d0660fb@nixpkgs.nixlore.dev>
References: <98093@nixpkgs.nixlore.dev> <98093.patch.aa442d0660fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98093#discussion_r504057860
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/portmod/default.nix b/pkgs/games/portmod/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +    export HOME=$(mktemp -d)
> +    pytest \
> +      --deselect test/test_masters.py::test_masters_esp \
> +      --deselect test/test_log.py::test_logging \
> +      --deselect test/test_loader.py::test_execute_network_permissions \
> +      --deselect test/test_loader.py::test_execute_permissions_bleed \
> +      --deselect test/test_loader.py::test_git
> +  '';

Same argument as before for pytestCheckHook.
