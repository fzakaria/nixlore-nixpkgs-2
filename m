From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python39Packages.lammps-cython: normalise name; python aliases
Date: Sun, 31 Oct 2021 13:43:43 +0000
Message-ID: <143998.rc739813172@nixpkgs.nixlore.dev>
In-Reply-To: <143998.patch.62453006868b@nixpkgs.nixlore.dev>
References: <143998@nixpkgs.nixlore.dev> <143998.patch.62453006868b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143998#discussion_r739813172
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -72,21 +72,22 @@ mapAliases ({
> [...]
>    smart_open = smart-open; # added 2021-03-14
>    smmap2 = throw "smmap2 has been deprecated, use smmap instead."; # added 2020-03-14
>    sphinxcontrib_plantuml = sphinxcontrib-plantuml; # added 2021-08-02
>    sqlalchemy_migrate = sqlalchemy-migrate; # added 2021-10-28
> -  topydo = throw "python3Packages.topydo was moved to topydo"; # added 2017-09-22
> -  tvnamer = throw "python3Packages.tvnamer was moved to tvnamer"; # added 2021-07-05
> +  topydo = throw "topydo was moved to topydo"; # added 2017-09-22
> +  tvnamer = throw "tvnamer was moved to tvnamer"; # added 2021-07-05

Both comments don't make much sense from my point of view. Perhaps:

```suggestion
  topydo = throw "topydo was moved to pkgs.topydo"; # added 2017-09-22
  tvnamer = throw "tvnamer was moved to pkgs.tvnamer"; # added 2021-07-05
```

Or follow the comment for `rotate-backups`.
