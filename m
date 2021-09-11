From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] csvs-to-sqlite: linking `click` version `7` explicitly to pass build
Date: Sat, 11 Sep 2021 21:31:53 +0000
Message-ID: <137442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137442
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix was copied from `watson`.

###### Motivation for this change
The application is requesting click in version 7.

related: https://github.com/simonw/csvs-to-sqlite/issues/80

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
```
 asbachb@nixo-t14s  ~/dev/src/nix/nixpkgs   fixup/csvs-to-sqlite  nix-shell -p nixpkgs-review --run "nixpkgs-review wip"
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
$ git worktree add /home/asbachb/.cache/nixpkgs-review/rev-009e1287b54111b31a60ad1e9cb530aab762c72a-dirty-1/nixpkgs 9f761047cc4d3a7d6b9bbf498fd4f93864e9b311
Preparing worktree (detached HEAD 9f761047cc4)
Updating files: 100% (27778/27778), done.
HEAD is now at 9f761047cc4 Merge pull request #137425 from SuperSandro2000/typora
$ nix-env --option system x86_64-linux -f /home/asbachb/.cache/nixpkgs-review/rev-009e1287b54111b31a60ad1e9cb530aab762c72a-dirty-1/nixpkgs -qaP --xml --out-path --show-trace
No diff detected, stopping review...
$ git worktree prune
```
- [x] Tested execution of all binary files (usually in `./result/bin/`)
```
 ✘ asbachb@nixo-t14s  ~/dev/src/nix/nixpkgs/result/bin  ./csvs-to-sqlite --help
Usage: csvs-to-sqlite [OPTIONS] PATHS... DBNAME

  PATHS: paths to individual .csv files or to directories containing .csvs

  DBNAME: name of the SQLite database file to create

Options:
  -s, --separator TEXT         Field separator in input .csv
  -q, --quoting INTEGER        Control field quoting behavior per csv.QUOTE_*
                               constants. Use one of QUOTE_MINIMAL (0),
                               QUOTE_ALL (1), QUOTE_NONNUMERIC (2) or
                               QUOTE_NONE (3).

  --skip-errors                Skip lines with too many fields instead of
                               stopping the import

  --replace-tables             Replace tables if they already exist
  -t, --table TEXT             Table to use (instead of using CSV filename)
  -c, --extract-column TEXT    One or more columns to 'extract' into a
                               separate lookup table. If you pass a simple
                               column name that column will be replaced with
                               integer foreign key references to a new table
                               of that name. You can customize the name of the
                               table like so:     state:States:state_name
                               
                               This will pull unique values from the 'state'
                               column and use them to populate a new 'States'
                               table, with an id column primary key and a
                               state_name column containing the strings from
                               the original column.

  -d, --date TEXT              One or more columns to parse into ISO formatted
                               dates

  -dt, --datetime TEXT         One or more columns to parse into ISO formatted
                               datetimes

  -df, --datetime-format TEXT  One or more custom date format strings to try
                               when parsing dates/datetimes

  -pk, --primary-key TEXT      One or more columns to use as the primary key
  -f, --fts TEXT               One or more columns to use to populate a full-
                               text index

  -i, --index TEXT             Add index on this column (or a compound index
                               with -i col1,col2)

  --shape TEXT                 Custom shape for the DB table - format is
                               csvcol:dbcol(TYPE),...

  --filename-column TEXT       Add a column with this name and populate with
                               CSV file name

  --no-index-fks               Skip adding index to foreign key columns
                               created using --extract-column (default is to
                               add them)

  --no-fulltext-fks            Skip adding full-text index on values extracted
                               using --extract-column (default is to add them)

  --just-strings               Import all columns as text strings by default
                               (and, if specified, still obey --shape,
                               --date/datetime, and --datetime-format)

  --version                    Show the version and exit.
  --help                       Show this message and exit.
```
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/137442
base-commit: 6957f6cb1efd2a3b9b85683bd2b3cae6c0b1068c
