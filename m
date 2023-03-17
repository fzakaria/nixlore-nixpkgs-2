From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlcmd: init at 0.15.3
Date: Fri, 17 Mar 2023 22:11:58 +0000
Message-ID: <221699.rc1140758997@nixpkgs.nixlore.dev>
In-Reply-To: <221699@nixpkgs.nixlore.dev>
References: <221699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221699#discussion_r1140758997
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/sqlcmd/default.nix b/pkgs/development/tools/database/sqlcmd/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  passthru = {
> +    tests.version = testers.testVersion {
> +      package = sqlcmd;
> +      command = "sqlcmd --version";
> +      inherit version;
> +    };
> +  };

```suggestion
  passthru.tests.version = testers.testVersion {
    inherit version;
    command = "sqlcmd --version";
    package = sqlcmd;    
  };
```
