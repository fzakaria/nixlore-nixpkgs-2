From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] swagger-codegen: 2.3.1 -> 2.4.19 (fix for CVE-2021-21363)
Date: Thu, 25 Mar 2021 00:41:00 +0000
Message-ID: <117540.c806274888@nixpkgs.nixlore.dev>
In-Reply-To: <117540@nixpkgs.nixlore.dev>
References: <117540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117540#issuecomment-806274888
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
$ nix-shell -I nixpkgs=. -p nixpkgs-review --run "nixpkgs-review pr 117540"
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs release-20.09:refs/nixpkgs-review/0 pull/117540/head:refs/nixpkgs-review/1
From https://github.com/NixOS/nixpkgs
 + 219ee8d0917...d395190b24b release-20.09         -> refs/nixpkgs-review/0  (forced update)
 * [new ref]                 refs/pull/117540/head -> refs/nixpkgs-review/1
$ git worktree add /home/rgauthier/.cache/nixpkgs-review/pr-117540/nixpkgs d395190b24b27a65588f4539c423d9807ad8d4e7
Preparing worktree (detached HEAD d395190b24b)
Updating files: 100% (22735/22735), done.
HEAD is now at d395190b24b wordpress: 5.5.3 -> 5.6.2
$ git merge --no-commit 7dcd4a49ba3479ad806732af3901242fa2aed512
Automatic merge went well; stopped before committing as requested
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/rgauthier/.cache/nixpkgs-review/pr-117540/build.nix
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
[2 built, 59 copied (259.3 MiB), 60.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/117540
1 package built:
swagger-codegen

$ nix-shell /home/rgauthier/.cache/nixpkgs-review/pr-117540/shell.nix
```
