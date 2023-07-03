From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hikari: init at 2.0.0.dev124
Date: Mon, 03 Jul 2023 18:43:53 +0000
Message-ID: <232557.rc1251189603@nixpkgs.nixlore.dev>
In-Reply-To: <232557.rc1244551306@nixpkgs.nixlore.dev>
References: <232557@nixpkgs.nixlore.dev> <232557.rc1244551306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232557#discussion_r1251189603
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hikari/default.nix b/pkgs/development/python-modules/hikari/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +  pythonImportChecks = [ "hikari" ];
> +
> +  disabled = pythonOlder "3.7";
> +
> +  postPatch = ''
> +    # hikari wants a Git commit hash.
> +    export SHA=$(git rev-list -n 1 ${version})

Fixed, my bad.
