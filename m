From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vmware-guest: fix headless option
Date: Fri, 22 Oct 2021 20:16:04 +0000
Message-ID: <142408.c949932974@nixpkgs.nixlore.dev>
In-Reply-To: <142408@nixpkgs.nixlore.dev>
References: <142408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142408#issuecomment-949932974
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There could be tests that try to build a VM configuration with

```
virtualisation.vmware.guest = {
  enable = true;
};
```
and 
```
virtualisation.vmware.guest = {
  enable = true;
  headless = true;
};
```
which would have caught this thanks to that specific new existance check.

Though they would not catch most other config errors which we would only see when we run those VMs, so I don't know if that  kind of thing would be worth doing.
