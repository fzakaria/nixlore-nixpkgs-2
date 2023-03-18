From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlcmd: init at 0.15.3
Date: Sat, 18 Mar 2023 16:41:25 +0000
Message-ID: <221858.rc1141054132@nixpkgs.nixlore.dev>
In-Reply-To: <221858.patch.aec2229553a6@nixpkgs.nixlore.dev>
References: <221858@nixpkgs.nixlore.dev> <221858.patch.aec2229553a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221858#discussion_r1141054132
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/sqlcmd/default.nix b/pkgs/development/tools/database/sqlcmd/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  meta = with lib; {
> +    description = "A command line tool for working with Microsoft SQL Server, Azure SQL Database, and Azure Synapse";
> +    homepage = "https://github.com/microsoft/go-sqlcmd";
> +    changelog = "https://github.com/microsoft/go-sqlcmd/releases";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ratsclub ];
> +  };
> +}

```suggestion
  meta = {
    description = "A command line tool for working with Microsoft SQL Server, Azure SQL Database, and Azure Synapse";
    homepage = "https://github.com/microsoft/go-sqlcmd";
    changelog = "https://github.com/microsoft/go-sqlcmd/releases";
    license = lib.licenses.mit;
    maintainers = [ lib.maintainers.ratsclub ];
  };
}
```

There is a problem when using `with` for statical analysis, so as a rule of thumb, avoid `with`, specially when nested (like `with lib; with maintainers;`)
  - More information: https://github.com/atorres1985-contrib/nixpkgs/commit/451dfa6d84586b5cb83e6a7254689dff66b4523a
