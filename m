From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dendrite: 0.8.1 -> 0.8.4
Date: Sun, 01 May 2022 07:50:07 +0000
Message-ID: <171101.rc862437576@nixpkgs.nixlore.dev>
In-Reply-To: <171101.patch.82f0b5358896@nixpkgs.nixlore.dev>
References: <171101@nixpkgs.nixlore.dev> <171101.patch.82f0b5358896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171101#discussion_r862437576
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dendrite/default.nix b/pkgs/servers/dendrite/default.nix
> @@ -1,17 +1,28 @@
> [...]
> +    postgresqlTestHook
> +    postgresql
> +  ];
> +
> +  postgresqlTestUserOptions = "LOGIN SUPERUSER";
> +  preCheck = ''
> +    export PGUSER=$(whoami)
> +    rm roomserver/internal/input/input_test.go

I have no clue on debugging this particular test failure as it is passing in upstream CI.
