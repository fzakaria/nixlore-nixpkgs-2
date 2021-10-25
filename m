From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tests/k3s: add a single-node docker test, tweak the existing test
Date: Mon, 25 Oct 2021 14:29:15 +0000
Message-ID: <142706.c950988056@nixpkgs.nixlore.dev>
In-Reply-To: <142706@nixpkgs.nixlore.dev>
References: <142706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142706#issuecomment-950988056
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The two test files are very equal. The few differences I found were:
```
< services.k3s.package = pkgs.k3s;
> services.k3s.docker = true;
--
< k3s ctr image import
> docker load
```
Wouldn't make sense to abstract this?
A `docker` boolean could be enough to handle this.
