From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gotify: refactor, use nix-update
Date: Sat, 09 Sep 2023 15:44:32 +0000
Message-ID: <253605.c1712540421@nixpkgs.nixlore.dev>
In-Reply-To: <253605@nixpkgs.nixlore.dev>
References: <253605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253605#issuecomment-1712540421
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And it fails with:
```
building

syntax: prefetch-yarn-deps [path to yarn.lock] [options]

Options:
  -h --help         Show this help
  -v --verbose      Verbose output
  --builder         Only perform the download to current directory, then exit
error: builder for '/nix/store/q36yma457qyhv9xhlsxangdrjisc9baw-offline.drv' failed with exit code 1;
       last 10 log lines:
       > configuring
       > no configure script, doing nothing
       > building
       >
       > syntax: prefetch-yarn-deps [path to yarn.lock] [options]
       >
       > Options:
       >   -h --help         Show this help
       >   -v --verbose      Verbose output
       >   --builder         Only perform the download to current directory, then exit
       For full logs, run 'nix log /nix/store/q36yma457qyhv9xhlsxangdrjisc9baw-offline.drv'.
Traceback (most recent call last):
  File "/nix/store/iayfpkqy1ngfiys9sixd8mf8q1raizcf-nix-update/bin/.nix-update-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/iayfpkqy1ngfiys9sixd8mf8q1raizcf-nix-update/lib/python3.11/site-packages/nix_update/__init__.py", line 287, in main
    package = update(options)
              ^^^^^^^^^^^^^^^
  File "/nix/store/iayfpkqy1ngfiys9sixd8mf8q1raizcf-nix-update/lib/python3.11/site-packages/nix_update/update.py", line 371, in update
    update_yarn_deps_hash(opts, package.filename, package.yarn_deps)
  File "/nix/store/iayfpkqy1ngfiys9sixd8mf8q1raizcf-nix-update/lib/python3.11/site-packages/nix_update/update.py", line 261, in update_yarn_deps_hash
    target_hash = nix_prefetch(opts, "offlineCache")
                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/iayfpkqy1ngfiys9sixd8mf8q1raizcf-nix-update/lib/python3.11/site-packages/nix_update/update.py", line 126, in nix_prefetch
    raise UpdateError(
nix_update.errors.UpdateError: failed to retrieve hash when trying to update gotify-server.offlineCache
```
