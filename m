From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glab: 1.23.0 -> 1.24.1
Date: Wed, 07 Dec 2022 09:41:25 +0000
Message-ID: <204918.c1340664001@nixpkgs.nixlore.dev>
In-Reply-To: <204918@nixpkgs.nixlore.dev>
References: <204918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204918#issuecomment-1340664001
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Don't have the permission to approve and run the tests

The "1 workflow awaiting approval" only appears when you target wrong branch before, it is a "no channel PR" action that will simply fail. It is fine to simply ignore it as long as you are targeting the correct branch now and I assume it should disappear on your next push.

---

Can you change the commit message to `glab: 1.23.0 -> 1.24.1`? Also ofborg says there is hash mismatch, you can't really just copy the sha256 from the homebrew PR, the source are handled in different way before we calculate the hash :-) I will simply suggest the trust on first use way - change the hash to a wrong one, try to build it locally and get the correct hash from the error logs.

```
trying https://gitlab.com/api/v4/projects/gitlab-org%2Fcli/repository/archive.tar.gz?sha=v1.24.1
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 15.7M    0 15.7M    0     0  11.2M      0 --:--:--  0:00:01 --:--:-- 11.2M
unpacking source archive /build/archive.tar.gz?sha=v1.24.1
error: hash mismatch in fixed-output derivation '/nix/store/wgmf1mfhj46mf5r1clyvn3f01d383jkd-source.drv':
         specified: sha256-3JQveAaqQXcUSDvVMjv83p7OrdftMxVPencDi0Fr3ZU=
            got:    sha256-CUchYPMBTINkMJg8TC8rKMVkrcj/Gy+ZxV7jbtMFvpg=
```
