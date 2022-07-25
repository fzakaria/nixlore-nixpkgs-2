From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add programs.smartctl.enable option
Date: Mon, 25 Jul 2022 21:31:51 +0000
Message-ID: <182824.c1194655884@nixpkgs.nixlore.dev>
In-Reply-To: <182824@nixpkgs.nixlore.dev>
References: <182824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182824#issuecomment-1194655884
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A more idiomatic approach would be to add wrapping as a dependency of such derivations, rather that enabling it globally via a module.

Like having a service that gets started with a custom `smartctl` wrapper first in $PATH that runs `sudo $real_smartctl` and have the nixos module configure sudoers accordingly?

I guess that could work.

(Potential downside: each module must implement their own wrappers.)

Note that an architecture like that seems stricter than what we have today -- several modules use `security.wrappers` today:

```
$ git grep -l security.wrappers nixos/modules | wc -l
68
```
