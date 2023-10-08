From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uhd: 4.4.0.0 -> 4.5.0.0
Date: Sun, 08 Oct 2023 11:46:05 +0000
Message-ID: <259749.c1752007102@nixpkgs.nixlore.dev>
In-Reply-To: <259749@nixpkgs.nixlore.dev>
References: <259749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259749#issuecomment-1752007102
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM.  I ran the update as documented and it looks as though it worked:

```
matthew@xin ~/D/nixpkgs (pkg/uhd)> nix-shell maintainers/scripts/update.nix --argstr package uhd --argstr commit true

Going to be running update for following packages:
 - uhd-4.5.0.0

Press Enter key to continue...

Running update for:
Preparing worktree (new branch 'update-tmpfftrsyp0')
Updating files: 100% (37477/37477), done.
HEAD is now at 4f03332c7031 uhd: 4.4.0.0 -> 4.5.0.0
 - uhd-4.5.0.0: UPDATING ...
 - uhd-4.5.0.0: DONE, no changes.
Deleted branch update-tmpfftrsyp0 (was 4f03332c7031).

Packages updated!
```

I wasn't aware of the `maintainers/scripts/update.nix` script; I've been executing the `update.sh` scripts manually.  In the case where the UHD update script is executed 'manually' we get:

```
./update.sh: line 7: $1: unbound variable
```

Maybe there should be a better error message in that case informing the user to use the above mechanism?
