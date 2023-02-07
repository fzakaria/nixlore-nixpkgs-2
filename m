From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pgadmin4-desktopmode: init at 6.19, pgadmin4: simplify tests
Date: Tue, 07 Feb 2023 12:00:45 +0000
Message-ID: <215110.rc1098567774@nixpkgs.nixlore.dev>
In-Reply-To: <215110.patch.a380674d85f4@nixpkgs.nixlore.dev>
References: <215110@nixpkgs.nixlore.dev> <215110.patch.a380674d85f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215110#discussion_r1098567774
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
> @@ -192,6 +145,11 @@ pythonPackages.buildPythonApplication rec {
>      # copy non-standard setup.py to local directory
>      # so setuptools-build-hook can call it
>      cp -v ../pkg/pip/setup_pip.py setup.py
> +
> +    ${lib.optionalString (!server-mode) ''
> +    substituteInPlace pgadmin4/config.py \
> +      --replace "SERVER_MODE = True" "SERVER_MODE = False"
> +    ''}

Keeping it in postPatch is more logically correct (IMO).
