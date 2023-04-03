From: "doubledup" <doubledup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-ethereum: 1.10.26 -> 1.11.5
Date: Mon, 03 Apr 2023 12:13:31 +0000
Message-ID: <221670.c1494212563@nixpkgs.nixlore.dev>
In-Reply-To: <221670@nixpkgs.nixlore.dev>
References: <221670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221670#issuecomment-1494212563
X-GitHub-Login: doubledup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing dependent packages with `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` fails, seems like a MySQL package for Common Lisp so I'm not sure it's related to this change.
```
nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 29, done.
remote: Counting objects: 100% (27/27), done.
remote: Compressing objects: 100% (17/17), done.
remote: Total 29 (delta 12), reused 15 (delta 9), pack-reused 2
Unpacking objects: 100% (29/29), 16.95 KiB | 159.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
   d59c85209d3..64a5b00d023  master     -> refs/nixpkgs-review/0
$ git worktree add /Users/daviddunn/.cache/nixpkgs-review/rev-e0205290f5319e219401a6ecbc5d42ac3e93112a/nixpkgs 64a5b00d0235a6abd85f0ed5e33775ab6febd9db
Preparing worktree (detached HEAD 64a5b00d023)
Updating files: 100% (34337/34337), done.
HEAD is now at 64a5b00d023 Merge pull request #224462 from wegank/scalp-mirror
$ nix-env --option system aarch64-darwin -f /Users/daviddunn/.cache/nixpkgs-review/rev-e0205290f5319e219401a6ecbc5d42ac3e93112a/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
error:
       … while querying the derivation named 'cl-mysql-20200610-git'

       … while evaluating the attribute 'nativeLibs' of the derivation 'cl-mysql-20200610-git'

       at /Users/daviddunn/.cache/nixpkgs-review/rev-e0205290f5319e219401a6ecbc5d42ac3e93112a/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:302:7:

          301|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          302|       name =
             |       ^
          303|         let

       error: attribute 'mysql-client' missing

       at /Users/daviddunn/.cache/nixpkgs-review/rev-e0205290f5319e219401a6ecbc5d42ac3e93112a/nixpkgs/pkgs/development/lisp-modules/ql.nix:59:22:

           58|     cl-mysql = super.cl-mysql.overrideLispAttrs (o: {
           59|       nativeLibs = [ pkgs.mysql-client ];
             |                      ^
           60|     });
$ git worktree prune
Traceback (most recent call last):
  File "/nix/store/q76l69048llcd3p6q4zzb8maj4f69j82-nixpkgs-review-2.8.0/bin/.nixpkgs-review-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/q76l69048llcd3p6q4zzb8maj4f69j82-nixpkgs-review-2.8.0/lib/python3.10/site-packages/nixpkgs_review/__init__.py", line 10, in main
    cli.main(command, args)
  File "/nix/store/q76l69048llcd3p6q4zzb8maj4f69j82-nixpkgs-review-2.8.0/lib/python3.10/site-packages/nixpkgs_review/cli/__init__.py", line 301, in main
    return cast(str, args.func(args))
  File "/nix/store/q76l69048llcd3p6q4zzb8maj4f69j82-nixpkgs-review-2.8.0/lib/python3.10/site-packages/nixpkgs_review/cli/rev.py", line 12, in rev_command
    return review_local_revision(f"rev-{commit}", args, commit)
  File "/nix/store/q76l69048llcd3p6q4zzb8maj4f69j82-nixpkgs-review-2.8.0/lib/python3.10/site-packages/nixpkgs_review/review.py", line 497, in review_local_revision
    review.review_commit(builddir.path, args.branch, commit, staged)
  File "/nix/store/q76l69048llcd3p6q4zzb8maj4f69j82-nixpkgs-review-2.8.0/lib/python3.10/site-packages/nixpkgs_review/review.py", line 263, in review_commit
    self.start_review(self.build_commit(branch_rev, reviewed_commit, staged), path)
  File "/nix/store/q76l69048llcd3p6q4zzb8maj4f69j82-nixpkgs-review-2.8.0/lib/python3.10/site-packages/nixpkgs_review/review.py", line 147, in build_commit
    base_packages = list_packages(
  File "/nix/store/q76l69048llcd3p6q4zzb8maj4f69j82-nixpkgs-review-2.8.0/lib/python3.10/site-packages/nixpkgs_review/review.py", line 335, in list_packages
    subprocess.run(cmd, stdout=tmp, check=True)
  File "/nix/store/n3qask6wrby75704dz3vcwnd3f9vkab8-python3-3.10.9/lib/python3.10/subprocess.py", line 526, in run
    raise CalledProcessError(retcode, process.args,
subprocess.CalledProcessError: Command '['nix-env', '--option', 'system', 'aarch64-darwin', '-f', '/Users/daviddunn/.cache/nixpkgs-review/rev-e0205290f5319e219401a6ecbc5d42ac3e93112a/nixpkgs', '-qaP', '--xml', '--out-path', '--show-trace', '--no-allow-import-from-derivation']' returned non-zero exit status 1.
```
