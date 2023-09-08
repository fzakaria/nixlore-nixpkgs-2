From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sharedown: use fetchYarnDeps
Date: Fri, 08 Sep 2023 16:59:55 +0000
Message-ID: <253755.c1711973762@nixpkgs.nixlore.dev>
In-Reply-To: <253755@nixpkgs.nixlore.dev>
References: <253755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253755#issuecomment-1711973762
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, the script was also broken before this change so I'll leave it up to someone else to fix it:
```
$ nix-shell maintainers/scripts/update.nix --argstr path sharedown

Going to be running update for following packages:
 - Sharedown-5.3.0

Press Enter key to continue...

Running update for:
 - Sharedown-5.3.0: UPDATING ...
 - Sharedown-5.3.0: ERROR

--- SHOWING ERROR LOG FOR Sharedown-5.3.0 ----------------------

  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 10804  100 10804    0     0  10741      0  0:00:01  0:00:01 --:--:-- 10750
warning puppeteer > @puppeteer/browsers > proxy-agent > pac-proxy-agent > pac-resolver > degenerator > vm2@3.9.19: The library contains critical security issues and should not be used for production! The maintenance of the project has been discontinued. Consider migrating your code to isolated-vm.
warning " > bootstrap@5.3.0" has unmet peer dependency "@popperjs/core@^2.11.7".
error /run/user/1000/tmp.rDKTlLocbZ/node_modules/keytar: Command failed.
Exit code: 127
Command: prebuild-install || npm run build
Arguments:
Directory: /run/user/1000/tmp.rDKTlLocbZ/node_modules/keytar
Output:
/usr/bin/env: ‘node’: Permission denied
/bin/sh: 1: npm: not found


--- SHOWING ERROR LOG FOR Sharedown-5.3.0 ----------------------
The update script for Sharedown-5.3.0 failed with exit code 127
```
