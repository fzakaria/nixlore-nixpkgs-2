From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] nixos/sourcehut: updates, fixes, hardening
Date: Sun, 15 Aug 2021 07:07:22 +0000
Message-ID: <133984.c899006905@nixpkgs.nixlore.dev>
In-Reply-To: <133984@nixpkgs.nixlore.dev>
References: <133984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133984#issuecomment-899006905
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might have been a problem with my own setup, but I had to wipe the entire previous installation, DB+state. Note: clear cookies after changing secrets.

When pushing to git. Should check if the warnings/permissions for logs need to be fixed.
```
2021/08/15 02:58:24 repo ID 1; name 'thing'; owner ID 1; owner name 'tomberek'; visibility 'public'; pusher type 'admin'; pusher suspension notice ''; access grant ''
2021/08/15 02:58:24 Executing command: [git-receive-pack /var/lib/sourcehut/gitsrht/repos/~tomberek/thing]
Enumerating objects: 3, done.
Counting objects: 100% (3/3), done.
Writing objects: 100% (3/3), 203 bytes | 203.00 KiB/s, done.
Total 3 (delta 0), reused 0 (delta 0), pack-reused 0
remote: 2021/08/15 02:58:24 Warning: unable to open log file: open /var/log/gitsrht-update-hook: permission denied (using stderr instead)
remote: hooks/pre-receive 2021/08/15 02:58:24 [hooks/pre-receive]
remote: hooks/pre-receive 2021/08/15 02:58:24 Running pre-receive for push f04eb06d-7eb0-4289-a2fe-cb1a9ae9d915
remote: 2021/08/15 02:58:24 Warning: unable to open log file: open /var/log/gitsrht-update-hook: permission denied (using stderr instead)
remote: hooks/update 2021/08/15 02:58:24 [hooks/update refs/heads/master 0000000000000000000000000000000000000000 a98c53622b5ad4f79e4158cd7e6aabc13f510c73]
remote: hooks/update 2021/08/15 02:58:24 Running update for push f04eb06d-7eb0-4289-a2fe-cb1a9ae9d915
remote: 2021/08/15 02:58:24 Warning: unable to open log file: open /var/log/gitsrht-update-hook: permission denied (using stderr instead)
remote: hooks/post-update 2021/08/15 02:58:24 [hooks/post-update refs/heads/master]
remote: hooks/post-update 2021/08/15 02:58:24 Running post-update for push f04eb06d-7eb0-4289-a2fe-cb1a9ae9d915
remote: hooks/post-update 2021/08/15 02:58:25 Skipping stage 3, no work
To git.srht.tomberek.info:~tomberek/thing
 * [new branch]      master -> master
Branch 'master' set up to track remote branch 'master' from 'origin'.
```

Edit: I just read the sshsrht comment: https://github.com/NixOS/nixpkgs/pull/133984/files#diff-4a251309b594fdd697eb23c8e2d64191de7e00668e928df0247cdab24cb71dfeR693-R705
