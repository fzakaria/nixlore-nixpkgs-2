From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/system-path: convert environment.systemPackages to an attrset
Date: Wed, 20 Sep 2023 16:01:22 +0000
Message-ID: <255086.c1728018902@nixpkgs.nixlore.dev>
In-Reply-To: <255086@nixpkgs.nixlore.dev>
References: <255086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255086#issuecomment-1728018902
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the following definition leads to an unfortunate error message:
```nix
systemPackages = pkgs.hello;
```
`hello` is an attrset, so its package attributes will be treated as packages instead. I think we should detect this mistake in the type and report that it should be `systemPackages.hello = <pkg>`.
