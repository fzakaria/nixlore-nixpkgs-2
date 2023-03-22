From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] consul: 1.15.0 -> 1.15.1
Date: Wed, 22 Mar 2023 16:06:00 +0000
Message-ID: <220190.c1479853260@nixpkgs.nixlore.dev>
In-Reply-To: <220190@nixpkgs.nixlore.dev>
References: <220190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220190#issuecomment-1479853260
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg eval

borg's consul.passthru.tests on aarch64-linux[^1] seems to be failing due to
[^1]: https://logs.nix.ci/?key=nixos/nixpkgs.220190&attempt_id=64339094-4f00-44d6-9df4-442215a770dc

```
server2 # [    5.317785] consul[852]: ==> failed to setup node ID: NodeID in /var/lib/consul/node-id is invalid: uuid string is wrong length
```

happining in [`rolling_reboot_test`](https://github.com/NixOS/nixpkgs/blob/cece2880925ae3ef222953859a37055919489474/nixos/tests/consul.nix#L148).

Fairly certain that's just a flaky test, encountering https://github.com/hashicorp/consul/issues/3489

I'll try looking into making the test less flaky by killing the network of each node and cleanly shutting down consul (without reaching the other nodes) instead of killing the whole server, to circumvent the linked consul bug.

Regarding the PR itself, I've already deployed this to prod -- all good :^)
