From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers: prefix number with underscore
Date: Mon, 17 Aug 2020 22:33:30 +0000
Message-ID: <95553.c675148021@nixpkgs.nixlore.dev>
In-Reply-To: <95553@nixpkgs.nixlore.dev>
References: <95553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95553#issuecomment-675148021
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm assuming having CI do something to the effect of:
```
  lib.mapAttrs (name: value:  assert (builtins.match "^([0-9]).*") name == null; value) lib.maintainers
```
where there's a check that a new maintainer doesn't start with a number.
