From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotop: fix build on Darwin
Date: Sun, 12 Mar 2023 06:03:00 +0000
Message-ID: <220765.c1465100851@nixpkgs.nixlore.dev>
In-Reply-To: <220765@nixpkgs.nixlore.dev>
References: <220765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220765#issuecomment-1465100851
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > The fix has been already accepted upstream. [xxxserxxx/gotop#234](https://github.com/xxxserxxx/gotop/pull/234)
> > > Have you tried compiling a later version first?
> > 
> > 
> > We ship gotop 4.2.0 which supposedly contains the change. But [xxxserxxx/gotop@3e3243f](https://github.com/xxxserxxx/gotop/commit/3e3243fa1f046c126bf9cb34d55a12963b3ac116) doesn't show up in https://github.com/xxxserxxx/gotop/commits/v4.2.0/go.mod. I'm confused.
> 
> Looks like changes were lost when that PR was merged 8f2739c12bdc0e5bc5179c13d98afe9f2c078b5d doesn't have the change.

```
git reset --hard 3e3243fa1f046c126bf9cb34d55a12963b3ac116
HEAD is now at 3e3243f Update gopsutil
[kirillvr@osaka:~/gotop]$ git merge 25aa78a6eecea089c4772ab99a7c5b56c1eadf7d
Auto-merging go.mod
CONFLICT (content): Merge conflict in go.mod
Auto-merging go.sum
CONFLICT (content): Merge conflict in go.sum
Automatic merge failed; fix conflicts and then commit the result.
```

so looks like changes indeed were lost during a merge
