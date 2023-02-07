From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pgadmin4-desktopmode: init at 6.19, pgadmin4: simplify tests
Date: Tue, 07 Feb 2023 11:59:34 +0000
Message-ID: <215110.rc1098566547@nixpkgs.nixlore.dev>
In-Reply-To: <215110.patch.a380674d85f4@nixpkgs.nixlore.dev>
References: <215110@nixpkgs.nixlore.dev> <215110.patch.a380674d85f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215110#discussion_r1098566547
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pgadmin4.nix b/nixos/tests/pgadmin4.nix
> @@ -65,75 +25,48 @@ in
> [...]
> -            && python regression/runtests.py --pkg feature_tests'
> -       )
> +  testScript = ''
> +    start_all()
> +    with subtest("Check pgadmin module"):
> +      machine.wait_for_unit("postgresql")
> +      machine.wait_for_unit("pgadmin")
> +      machine.wait_until_succeeds("curl -s localhost:5050")

Shall we check if the response contains some special string? Like the application name.
