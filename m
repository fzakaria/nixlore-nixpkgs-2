From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hydra.nixos.org problems with database (probably)
Date: Fri, 22 May 2020 18:09:05 +0000
Message-ID: <88618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88618
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jobsets now fail to evaluate with errors like this extended example from [trunk-combined](https://hydra.nixos.org/jobset/nixos/trunk-combined#tabs-errors):
```
Errors occurred at 2020-05-22 19:58:57.

DBIx::Class::Storage::DBI::_dbh_execute(): DBI Exception: DBD::Pg::st execute failed: ERROR:  insert or update on table "builds" violates foreign key constraint "fk3"
DETAIL:  Key (project, jobset, job)=(nixos, trunk-combined, nixpkgs.xfce.xfce4_eyes_plugin.x86_64-linux) is not present in table "jobs". [for Statement "UPDATE builds SET iscurrent = ? WHERE ( id IN ( SELECT build.id FROM jobsetevalmembers me  JOIN builds build ON build.id = me.build WHERE ( me.eval = ? ) ) )" with ParamValues: 1='1', 2='1588817'] at /nix/store/zwhrmhwqkwwvg6454z320993g6947z0c-hydra-0.1.20200512.15a45f1/bin/.hydra-eval-jobset-wrapped line 750
```
It seems very unlikely to have been caused by nixpkgs changes, as I see it on multiple branches.  (I'm opening here anyway, for lack of knowledge of a better place.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/88618
