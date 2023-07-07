From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liquibase: add update script
Date: Fri, 07 Jul 2023 02:01:57 +0000
Message-ID: <241960.rc1255126747@nixpkgs.nixlore.dev>
In-Reply-To: <241960.rc1255009166@nixpkgs.nixlore.dev>
References: <241960@nixpkgs.nixlore.dev> <241960.rc1255009166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241960#discussion_r1255126747
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/liquibase/default.nix b/pkgs/development/tools/database/liquibase/default.nix
> @@ -13,6 +14,8 @@
>  }:
>  
>  let
> +  repoUrl = "https://github.com/liquibase/liquibase";

This is not needed. You can simply write

```nix
  passthru.updateScript = gitUpdater {
    url = https://github.com/liquibase/liquibase";
```

Nix is not a macro language. Such "textual substitutions" are neither elegant nor useful.
