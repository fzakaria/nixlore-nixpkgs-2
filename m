From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gphotos-sync: init at 2.14.2
Date: Fri, 26 Mar 2021 16:59:26 +0000
Message-ID: <116570.rc602452669@nixpkgs.nixlore.dev>
In-Reply-To: <116570.rc599228137@nixpkgs.nixlore.dev>
References: <116570@nixpkgs.nixlore.dev> <116570.rc599228137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116570#discussion_r602452669
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/gphotos-sync/default.nix b/pkgs/tools/backup/gphotos-sync/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  checkInputs = with python3Packages; [
> +    pytestCheckHook
> +    mock
> +  ];
> +  checkPhase = ''
> +    export HOME=$(mktemp -d)
> +
> +    # patch to skip all tests that do network access

I think the alternative is to skip them by name.
