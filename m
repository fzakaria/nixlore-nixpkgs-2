From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dendrite: 0.8.1 -> 0.8.4
Date: Wed, 11 May 2022 10:31:43 +0000
Message-ID: <171101.rc870139316@nixpkgs.nixlore.dev>
In-Reply-To: <171101.rc862437576@nixpkgs.nixlore.dev>
References: <171101@nixpkgs.nixlore.dev> <171101.rc862437576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171101#discussion_r870139316
X-GitHub-Login: thiagokokada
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

Can you please add a comment here them? Just to remember someone in the future that we may want to fix this test?
