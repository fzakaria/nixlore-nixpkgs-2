From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra.nixos.org problems with database (probably)
Date: Sat, 23 May 2020 09:04:01 +0000
Message-ID: <88618.c633010862@nixpkgs.nixlore.dev>
In-Reply-To: <88618@nixpkgs.nixlore.dev>
References: <88618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88618#issuecomment-633010862
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just now after I wanted staging-next to be evaluated (about half an hour ago, so May 23rd 10:30 CEST).
https://hydra.nixos.org/jobset/nixpkgs/staging-next#tabs-errors
8a77c900ddf7477e5e2ffbdb41008f37f4ef0188

```
Errors occurred at 2020-05-23 10:58:22.

DBIx::Class::Storage::DBI::_dbh_execute(): DBI Exception: DBD::Pg::st execute failed: ERROR:  insert or update on table "builds" violates foreign key constraint "fk3"
DETAIL:  Key (project, jobset, job)=(nixpkgs, staging-next, xfce.xfce4_cpugraph_plugin.x86_64-linux) is not present in table "jobs". [for Statement "UPDATE builds SET iscurrent = ? WHERE ( id IN ( SELECT build.id FROM jobsetevalmembers me  JOIN builds build ON build.id = me.build WHERE ( me.eval = ? ) ) )" with ParamValues: 1='1', 2='1588935'] at /nix/store/zwhrmhwqkwwvg6454z320993g6947z0c-hydra-0.1.20200512.15a45f1/bin/.hydra-eval-jobset-wrapped line 750
```
