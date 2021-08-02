From: "LoganBarnett" <LoganBarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Crystal broken on darwin/macOS (not just 0.32.x)
Date: Mon, 02 Aug 2021 19:24:52 +0000
Message-ID: <131268.c891274369@nixpkgs.nixlore.dev>
In-Reply-To: <131268@nixpkgs.nixlore.dev>
References: <131268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131268#issuecomment-891274369
X-GitHub-Login: LoganBarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin you are correct re: Ameba - my mistake.

`mint` does not seem to complete building due to `mint.dwarf`. There is a working `mint` binary though. Build, log, and `--help` output below for `mint`:
``` sh
$ nixpkgs-review pr 131808 -p mint
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/131808/head:refs/nixpkgs-review/1
remote: Enumerating objects: 3734, done.
remote: Counting objects: 100% (2079/2079), done.
remote: Compressing objects: 100% (224/224), done.
remote: Total 3734 (delta 1885), reused 1989 (delta 1841), pack-reused 1655
Receiving objects: 100% (3734/3734), 3.13 MiB | 6.82 MiB/s, done.
Resolving deltas: 100% (2521/2521), completed with 684 local objects.
From https://github.com/NixOS/nixpkgs
   04c25b81ac7..0d0a612f404  master     -> refs/nixpkgs-review/0
$ git worktree add /Users/logan/.cache/nixpkgs-review/pr-131808-6/nixpkgs 0d0a612f404ec5ce1bb0bec081812417563fb4eb
Preparing worktree (detached HEAD 0d0a612f404)
Updating files: 100% (27244/27244), done.
HEAD is now at 0d0a612f404 Merge pull request #132353 from Ma27/bump-captive-browser
$ git merge --no-commit --no-ff 58fa968cedd0bc1e0832c4b928b6930173268ba1
Auto-merging pkgs/top-level/all-packages.nix
Automatic merge went well; stopped before committing as requested
warning: ignoring the user-specified setting 'experimental-features', because it is a restricted setting and you are not a trusted user
warning: ignoring the user-specified setting 'system', because it is a restricted setting and you are not a trusted user
warning: ignoring the user-specified setting 'experimental-features', because it is a restricted setting and you are not a trusted user
warning: ignoring the user-specified setting 'system', because it is a restricted setting and you are not a trusted user
warning: ignoring the user-specified setting 'experimental-features', because it is a restricted setting and you are not a trusted user
warning: ignoring the user-specified setting 'system', because it is a restricted setting and you are not a trusted user
$ nix --experimental-features nix-command build --no-link --keep-going -f /Users/logan/.cache/nixpkgs-review/pr-131808-6/build.nix
warning: ignoring the user-specified setting 'experimental-features', because it is a restricted setting and you are not a trusted user
building '/nix/store/2sf94zd6fivk664rp32x85k75v2y9mnm-mint-0.14.0.drv'...
builder for '/nix/store/2sf94zd6fivk664rp32x85k75v2y9mnm-mint-0.14.0.drv' failed with exit code 126; last 10 log lines:
    init            # Initializes a new project
    install         # Installs dependencies
    lint            # Lints the project for syntax and type errors
    loc             # Counts Lines of Code
    ls              # Language Server
    sandbox-server  # Server for compiling sandbox applications
    start           # Starts the development server
    test            # Runs the tests
    version         # Shows version
  /nix/store/3yq0m0kprzf172ljfwdl6sidvf6v6j9i-stdenv-darwin/setup: line 1323: /nix/store/vc9rjdcsh49vszlz0fp4v78h23j2jwxw-mint-0.14.0/bin/mint.dwarf: cannot execute binary file: Exec format error
cannot build derivation '/nix/store/lbvdc2addj9sm3ygwi1mx9zw4s7cb1v0-review-shell.drv': 1 dependencies couldn't be built
error: build of '/nix/store/lbvdc2addj9sm3ygwi1mx9zw4s7cb1v0-review-shell.drv' failed

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/131808

1 package failed to build:
mint

warning: ignoring the user-specified setting 'experimental-features', because it is a restricted setting and you are not a trusted user
$ nix-shell /Users/logan/.cache/nixpkgs-review/pr-131808-6/shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-131808-6]$ cat logs/mint.log
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/00kfi2iw9dvr92dxidxqd6wqdw86m3mw-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
@nix { "action": "setPhase", "phase": "buildPhase" }
building
baked_file_system: checking...
kemal: checking...
radix: checking...
kilt: checking...
exception_page: checking...
admiral: checking...
dotenv: checking...
markd: checking...
Dependencies are satisfied
mkdir /private/tmp/nix-build-mint-0.14.0.drv-0/source/bin
Building: mint
crystal build -o /private/tmp/nix-build-mint-0.14.0.drv-0/source/bin/mint src/mint.cr --release --progress
@nix { "action": "setPhase", "phase": "checkPhase" }
running tests
................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................

Finished in 1.18 seconds
2288 examples, 0 failures, 0 errors, 0 pending
@nix { "action": "setPhase", "phase": "installPhase" }
installing
@nix { "action": "setPhase", "phase": "fixupPhase" }
post-installation fixup
strip is /nix/store/falx4gakl6k1q64aqr4f8mvy8vfqcqaq-cctools-binutils-darwin-949.0.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vc9rjdcsh49vszlz0fp4v78h23j2jwxw-mint-0.14.0/bin 
patching script interpreter paths in /nix/store/vc9rjdcsh49vszlz0fp4v78h23j2jwxw-mint-0.14.0
@nix { "action": "setPhase", "phase": "installCheckPhase" }
running install tests
Usage:
  /nix/store/vc9rjdcsh49vszlz0fp4v78h23j2jwxw-mint-0.14.0/bin/mint [flags...] [arg...]

Mint

Flags:
  --env, -e       # Loads the given .env file
  --help          # Displays help for the current command.

Subcommands:
  build           # Builds the project for production
  clean           # Removes artifacts (directories) created by Mint
  compile         # Compiles the project into a single JavaScript file
  docs            # Starts the documentation server
  format          # Formats source files
  init            # Initializes a new project
  install         # Installs dependencies
  lint            # Lints the project for syntax and type errors
  loc             # Counts Lines of Code
  ls              # Language Server
  sandbox-server  # Server for compiling sandbox applications
  start           # Starts the development server
  test            # Runs the tests
  version         # Shows version
/nix/store/3yq0m0kprzf172ljfwdl6sidvf6v6j9i-stdenv-darwin/setup: line 1323: /nix/store/vc9rjdcsh49vszlz0fp4v78h23j2jwxw-mint-0.14.0/bin/mint.dwarf: cannot execute binary file: Exec format error

[nix-shell:~/.cache/nixpkgs-review/pr-131808-6]$ ls failed_results/mint/bin
mint  mint.dwarf

[nix-shell:~/.cache/nixpkgs-review/pr-131808-6]$ ls failed_results/mint/bin/mint --help
Usage: ls [OPTION]... [FILE]...
List information about the FILEs (the current directory by default).
Sort entries alphabetically if none of -cftuvSUX nor --sort is specified.

Mandatory arguments to long options are mandatory for short options too.
  -a, --all                  do not ignore entries starting with .
  -A, --almost-all           do not list implied . and ..
      --author               with -l, print the author of each file
  -b, --escape               print C-style escapes for nongraphic characters
      --block-size=SIZE      with -l, scale sizes by SIZE when printing them;
                               e.g., '--block-size=M'; see SIZE format below
  -B, --ignore-backups       do not list implied entries ending with ~
  -c                         with -lt: sort by, and show, ctime (time of last
                               modification of file status information);
                               with -l: show ctime and sort by name;
                               otherwise: sort by ctime, newest first
  -C                         list entries by columns
      --color[=WHEN]         colorize the output; WHEN can be 'always' (default
                               if omitted), 'auto', or 'never'; more info below
  -d, --directory            list directories themselves, not their contents
  -D, --dired                generate output designed for Emacs' dired mode
  -f                         do not sort, enable -aU, disable -ls --color
  -F, --classify             append indicator (one of */=>@|) to entries
      --file-type            likewise, except do not append '*'
      --format=WORD          across -x, commas -m, horizontal -x, long -l,
                               single-column -1, verbose -l, vertical -C
      --full-time            like -l --time-style=full-iso
  -g                         like -l, but do not list owner
      --group-directories-first
                             group directories before files;
                               can be augmented with a --sort option, but any
                               use of --sort=none (-U) disables grouping
  -G, --no-group             in a long listing, don't print group names
  -h, --human-readable       with -l and -s, print sizes like 1K 234M 2G etc.
      --si                   likewise, but use powers of 1000 not 1024
  -H, --dereference-command-line
                             follow symbolic links listed on the command line
      --dereference-command-line-symlink-to-dir
                             follow each command line symbolic link
                               that points to a directory
      --hide=PATTERN         do not list implied entries matching shell PATTERN
                               (overridden by -a or -A)
      --hyperlink[=WHEN]     hyperlink file names; WHEN can be 'always'
                               (default if omitted), 'auto', or 'never'
      --indicator-style=WORD  append indicator with style WORD to entry names:
                               none (default), slash (-p),
                               file-type (--file-type), classify (-F)
  -i, --inode                print the index number of each file
  -I, --ignore=PATTERN       do not list implied entries matching shell PATTERN
  -k, --kibibytes            default to 1024-byte blocks for disk usage;
                               used only with -s and per directory totals
  -l                         use a long listing format
  -L, --dereference          when showing file information for a symbolic
                               link, show information for the file the link
                               references rather than for the link itself
  -m                         fill width with a comma separated list of entries
  -n, --numeric-uid-gid      like -l, but list numeric user and group IDs
  -N, --literal              print entry names without quoting
  -o                         like -l, but do not list group information
  -p, --indicator-style=slash
                             append / indicator to directories
  -q, --hide-control-chars   print ? instead of nongraphic characters
      --show-control-chars   show nongraphic characters as-is (the default,
                               unless program is 'ls' and output is a terminal)
  -Q, --quote-name           enclose entry names in double quotes
      --quoting-style=WORD   use quoting style WORD for entry names:
                               literal, locale, shell, shell-always,
                               shell-escape, shell-escape-always, c, escape
                               (overrides QUOTING_STYLE environment variable)
  -r, --reverse              reverse order while sorting
  -R, --recursive            list subdirectories recursively
  -s, --size                 print the allocated size of each file, in blocks
  -S                         sort by file size, largest first
      --sort=WORD            sort by WORD instead of name: none (-U), size (-S),
                               time (-t), version (-v), extension (-X)
      --time=WORD            change the default of using modification times;
                               access time (-u): atime, access, use;
                               change time (-c): ctime, status;
                               birth time: birth, creation;
                             with -l, WORD determines which time to show;
                             with --sort=time, sort by WORD (newest first)
      --time-style=TIME_STYLE  time/date format with -l; see TIME_STYLE below
  -t                         sort by time, newest first; see --time
  -T, --tabsize=COLS         assume tab stops at each COLS instead of 8
  -u                         with -lt: sort by, and show, access time;
                               with -l: show access time and sort by name;
                               otherwise: sort by access time, newest first
  -U                         do not sort; list entries in directory order
  -v                         natural sort of (version) numbers within text
  -w, --width=COLS           set output width to COLS.  0 means no limit
  -x                         list entries by lines instead of by columns
  -X                         sort alphabetically by entry extension
  -Z, --context              print any security context of each file
  -1                         list one file per line.  Avoid '\n' with -q or -b
      --help     display this help and exit
      --version  output version information and exit

The SIZE argument is an integer and optional unit (example: 10K is 10*1024).
Units are K,M,G,T,P,E,Z,Y (powers of 1024) or KB,MB,... (powers of 1000).
Binary prefixes can be used, too: KiB=K, MiB=M, and so on.

The TIME_STYLE argument can be full-iso, long-iso, iso, locale, or +FORMAT.
FORMAT is interpreted like in date(1).  If FORMAT is FORMAT1<newline>FORMAT2,
then FORMAT1 applies to non-recent files and FORMAT2 to recent files.
TIME_STYLE prefixed with 'posix-' takes effect only outside the POSIX locale.
Also the TIME_STYLE environment variable sets the default style to use.

Using color to distinguish file types is disabled both by default and
with --color=never.  With --color=auto, ls emits color codes only when
standard output is connected to a terminal.  The LS_COLORS environment
variable can change the settings.  Use the dircolors command to set it.

Exit status:
 0  if OK,
 1  if minor problems (e.g., cannot access subdirectory),
 2  if serious trouble (e.g., cannot access command-line argument).

GNU coreutils online help: <https://www.gnu.org/software/coreutils/>
Full documentation <https://www.gnu.org/software/coreutils/ls>
or available locally via: info '(coreutils) ls invocation'
```
