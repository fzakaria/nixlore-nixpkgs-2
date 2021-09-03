From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockfmt: init at 0.3.3
Date: Fri, 03 Sep 2021 14:49:46 +0000
Message-ID: <136568.r746190602@nixpkgs.nixlore.dev>
In-Reply-To: <136568@nixpkgs.nixlore.dev>
References: <136568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136568#pullrequestreview-746190602
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.maintainers` is set
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/136568#issuecomment-912588905)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-136568]$ ./results/dockfmt/bin/dockfmt 
dockfmt -  Dockerfile format.

Usage: dockfmt <command>
[...]
```
You could try to set the version in the output by adding something like:
```text
  ldflags = [
    "-w" "-s"
    "-X github.com/jessfraz/dockfmt/version.VERSION=${version}"
  ];
```
```bash
...ew/pr-136568]$ ./results/dockfmt/bin/dockfmt version
ship:
 version     : 
 git hash    : 
```
Not a blocker, but helps the users to quickly identify the release they are running.

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
