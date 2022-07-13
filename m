From: "shanesveller" <shanesveller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: 0.64.0 -> 0.65.0
Date: Wed, 13 Jul 2022 20:33:37 +0000
Message-ID: <181395.c1183650630@nixpkgs.nixlore.dev>
In-Reply-To: <181395@nixpkgs.nixlore.dev>
References: <181395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181395#issuecomment-1183650630
X-GitHub-Login: shanesveller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a probably-unrelated error on `nixpkgs-review rev HEAD` or `pr 181395` for `aarch64-darwin`, but it builds/runs successfully using `nix build` directly:

nixpkgs error
```
❯ nixpkgs-review rev HEAD
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
$ git worktree add /Users/shanesveller/.cache/nixpkgs-review/rev-f9418f4eabdc1a32bbc2a16c6a4b36606dddfa5d-1/nixpkgs af38697574ea1b8545cce88d006959598d79812a
Preparing worktree (detached HEAD af38697574e)
Updating files: 100% (31019/31019), done.
HEAD is now at af38697574e Merge pull request #181259 from primeos/chromiumBeta
$ nix-env --option system aarch64-darwin -f /Users/shanesveller/.cache/nixpkgs-review/rev-f9418f4eabdc1a32bbc2a16c6a4b36606dddfa5d-1/nixpkgs -qaP --xml --out-path --show-trace
error: attribute 'aarch64-darwin' missing

       at /Users/shanesveller/.cache/nixpkgs-review/rev-f9418f4eabdc1a32bbc2a16c6a4b36606dddfa5d-1/nixpkgs/pkgs/applications/networking/cluster/hadoop/default.nix:32:17:

           31|       inherit pname jdk libPatches untarDir openssl;
           32|       version = versions.${stdenv.system};
             |                 ^
           33|       src = fetchurl {

       … while evaluating the attribute 'version'

       at /Users/shanesveller/.cache/nixpkgs-review/rev-f9418f4eabdc1a32bbc2a16c6a4b36606dddfa5d-1/nixpkgs/pkgs/applications/networking/cluster/hadoop/default.nix:32:7:

           31|       inherit pname jdk libPatches untarDir openssl;
           32|       version = versions.${stdenv.system};
             |       ^
           33|       src = fetchurl {

       … while evaluating anonymous lambda

       at /Users/shanesveller/.cache/nixpkgs-review/rev-f9418f4eabdc1a32bbc2a16c6a4b36606dddfa5d-1/nixpkgs/lib/strings.nix:820:3:

          819|   in
          820|   string:
             |   ^
          821|   # First detect the common case of already valid strings, to speed those up

       … from call site

       at /Users/shanesveller/.cache/nixpkgs-review/rev-f9418f4eabdc1a32bbc2a16c6a4b36606dddfa5d-1/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:287:9:

          286|         in
          287|         lib.strings.sanitizeDerivationName (
             |         ^
          288|           if attrs ? name
$ git worktree prune
Traceback (most recent call last):
  File "/nix/store/6jywxki2pridaxsp7q30shr18s9d45in-nixpkgs-review-2.6.4/bin/.nixpkgs-review-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/6jywxki2pridaxsp7q30shr18s9d45in-nixpkgs-review-2.6.4/lib/python3.9/site-packages/nixpkgs_review/__init__.py", line 10, in main
    cli.main(command, args)
  File "/nix/store/6jywxki2pridaxsp7q30shr18s9d45in-nixpkgs-review-2.6.4/lib/python3.9/site-packages/nixpkgs_review/cli/__init__.py", line 280, in main
    return cast(str, args.func(args))
  File "/nix/store/6jywxki2pridaxsp7q30shr18s9d45in-nixpkgs-review-2.6.4/lib/python3.9/site-packages/nixpkgs_review/cli/rev.py", line 12, in rev_command
    return review_local_revision(f"rev-{commit}", args, commit)
  File "/nix/store/6jywxki2pridaxsp7q30shr18s9d45in-nixpkgs-review-2.6.4/lib/python3.9/site-packages/nixpkgs_review/review.py", line 470, in review_local_revision
    review.review_commit(builddir.path, args.branch, commit, staged)
  File "/nix/store/6jywxki2pridaxsp7q30shr18s9d45in-nixpkgs-review-2.6.4/lib/python3.9/site-packages/nixpkgs_review/review.py", line 246, in review_commit
    self.start_review(self.build_commit(branch_rev, reviewed_commit, staged), path)
  File "/nix/store/6jywxki2pridaxsp7q30shr18s9d45in-nixpkgs-review-2.6.4/lib/python3.9/site-packages/nixpkgs_review/review.py", line 143, in build_commit
    base_packages = list_packages(str(self.worktree_dir()), self.system)
  File "/nix/store/6jywxki2pridaxsp7q30shr18s9d45in-nixpkgs-review-2.6.4/lib/python3.9/site-packages/nixpkgs_review/review.py", line 313, in list_packages
    subprocess.run(cmd, stdout=tmp, check=True)
  File "/nix/store/3j597kh7v63953sn6a5sbn2yfngbv21b-python3-3.9.13/lib/python3.9/subprocess.py", line 528, in run
    raise CalledProcessError(retcode, process.args,
subprocess.CalledProcessError: Command '['nix-env', '--option', 'system', 'aarch64-darwin', '-f', '/Users/shanesveller/.cache/nixpkgs-review/rev-f9418f4eabdc1a32bbc2a16c6a4b36606dddfa5d-1/nixpkgs', '-qaP', '--xml', '--out-path', '--show-trace']' returned non-zero exit status 1.
```
Built as expected on `x86_64-linux`. My intel Mac is still churning.
