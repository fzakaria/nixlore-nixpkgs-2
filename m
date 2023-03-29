From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: implement opt-in JIT support
Date: Wed, 29 Mar 2023 00:31:34 +0000
Message-ID: <221851.rc1151280050@nixpkgs.nixlore.dev>
In-Reply-To: <221851.patch.e2fb65175228@nixpkgs.nixlore.dev>
References: <221851@nixpkgs.nixlore.dev> <221851.patch.e2fb65175228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221851#discussion_r1151280050
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql-jit.nix b/nixos/tests/postgresql-jit.nix
> @@ -0,0 +1,50 @@
> [...]
> +        enable = true;
> +        enableJIT = true;
> +        package = pkgs.${packageName};
> +        initialScript = pkgs.writeText "init.sql" ''
> +          create table demo (id int);
> +          ${lib.concatStrings (lib.genList (n: ''
> +            insert into demo (id) values (${toString (n+1)});
> +          '') 5)}

```suggestion
          insert into demo (id) select generate_series(1, 5);
```
