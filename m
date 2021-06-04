From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos-vm/tests: Refactor nixos-vm tests
Date: Fri, 04 Jun 2021 20:54:07 +0000
Message-ID: <125418.c854992459@nixpkgs.nixlore.dev>
In-Reply-To: <125418@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418#issuecomment-854992459
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Ok. what is the UX of doing machine.start() (not doing start_all()) and then having qemu assume a network that simply was not created yet?
> 
> Bad! wink +1 Thanks!

This is now solved by affording the user full control:
```
./result/bin/nixos-test-driver
Machine state will be reset. To keep it, pass --keep-vm-state
    -> delete state @ /tmp/vm-state-machine1
Available Symbols:
    machine1  -  vlan1
    -------
    pprint, os, driver, logger, vlans, machines, start_all, test_script, subtest
```

(`vlan1` in scope so users can start stop them individually)

@tfc I suggest that we mark our previous conversation as "resolved" and bounce further ides on https://matrix.to/#/#nixpkgs-pr-125372:matrix.org to keep the conversation tidy for other reviewers who just stepped in.
