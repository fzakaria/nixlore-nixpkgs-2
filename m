From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aliases: cleanup throws from before 2023-01-01
Date: Mon, 02 Oct 2023 22:44:20 +0000
Message-ID: <258462.c1743873898@nixpkgs.nixlore.dev>
In-Reply-To: <258462@nixpkgs.nixlore.dev>
References: <258462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258462#issuecomment-1743873898
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git show HEAD~2 --unified=0 | rg -v "(throw|@@)"`

```
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
-  nodejs-10_x = nodejs_10; # Added 2022-11-06
-  nodejs-12_x = nodejs_12; # Added 2022-11-06
-  percona-server = percona-server56; # Added 2022-11-01
-  # postgresql
-  postgresql96 = postgresql_9_6;
-  slurm-llnl-full = slurm-full; # renamed July 2017
```

nodejs_10 and nodejs_12 were throws:

```
-  nodejs_10 = throw "nodejs-10_x has been removed. Use a newer version instead."; # Added 2022-05-31
-  nodejs-10_x = nodejs_10; # Added 2022-11-06
-  nodejs_12 = throw "nodejs-12_x has been removed. Use a newer version instead."; # Added 2022-07-04
-  nodejs-12_x = nodejs_12; # Added 2022-11-06
```

precona-server was throw:

```
-  percona-server = percona-server56; # Added 2022-11-01
-  percona-server56 = throw "'percona-server56' has been dropped due to lack of maintenance, no upstream support and security issues"; # Added 2022-11-01
```

postgresql_9_6 was throw:

```
-  postgresql96 = postgresql_9_6;
-  postgresql_9_6 = throw "postgresql_9_6 has been removed from nixpkgs, as this version is no longer supported by upstream"; # Added 2021-12-03
```

slurm-full was throw:

```
-  slurm-full = throw "'slurm-full' has been renamed to/replaced by 'slurm'"; # Converted to throw 2022-02-22
-  slurm-llnl-full = slurm-full; # renamed July 2017
```

HEAD~1 has a lot of multiline throws / aliases to throws. Can't think of a quick check other than manual review of that commit.

HEAD removes a throw from a nixpkgs derivation (gnome2) and results in 0 rebuilds.
