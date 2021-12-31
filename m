From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-shepherd: init at 0.8.1
Date: Fri, 31 Dec 2021 18:36:06 +0000
Message-ID: <152982.c1003433122@nixpkgs.nixlore.dev>
In-Reply-To: <152982@nixpkgs.nixlore.dev>
References: <152982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152982#issuecomment-1003433122
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note it builds on macOS but fails to run because there's no FHS
```
[nix-shell:~/.../nixpkgs-review/pr-152982]$ shepherd 
Backtrace:
           3 (primitive-load "/nix/store/8y36q16izwfwnc34lbb9c74b2dy…")
In shepherd.scm:
    236:9  2 (main . _)
In shepherd/support.scm:
   388:20  1 (verify-dir _ #:secure? _)
In unknown file:
           0 (stat "/run/user/501/shepherd" #<undefined>)

ERROR: In procedure stat:
In procedure stat: No such file or directory: "/run/user/501/shepherd"
```
