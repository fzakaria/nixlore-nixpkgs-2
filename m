From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: symlinks for kubectl crictl & ctr
Date: Tue, 02 May 2023 11:26:40 +0000
Message-ID: <228581.r1408908941@nixpkgs.nixlore.dev>
In-Reply-To: <228581@nixpkgs.nixlore.dev>
References: <228581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228581#pullrequestreview-1408908941
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm of two minds on this one.

On one hand, this does mimic what the installer script does, and this is generally useful.

On the other hand, for people who already have k3s and kubectl installed, this will require them to go and `hiPrio` kubectl or whatever.

For example, on my machine, this PR would result in:

```
error: collision between `/nix/store/zzq9c8703pni9j1fq2r5g3jb9p5yyvq7-kubectl-1.27.0/bin/kubectl' and `/nix/store/9fa664w1kxplkkpmdwm7wjd8pbrpqxz8-k3s-1.26.4+k3s1/bin/kubectl'
```

This is of course because I have both kubectl and k3s installed, and that seems to me like it's probably pretty common.

Should we set `priority` to a lower value in `k3s`'s `meta` to ensure we don't override existing kubectl commands?

That matches closer what the upstream script does, and I think people should generally prefer the non-k3s versions of kubectl and crictl.
