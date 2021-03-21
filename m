From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] inspircd: init at 3.9.0
Date: Sun, 21 Mar 2021 11:04:24 +0000
Message-ID: <117073.c803555443@nixpkgs.nixlore.dev>
In-Reply-To: <117073@nixpkgs.nixlore.dev>
References: <117073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117073#issuecomment-803555443
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, if I start it with an empty config, it fails with:

```
> touch conf
> ~/nixpkgs/result/bin/inspircd --config ./conf
InspIRCd - Internet Relay Chat Daemon
See /INFO for contributors & authors

InspIRCd Process ID: 23697
Failed to write PID-file '/nix/store/c7phjasbrr2g7p55w0ad5yyd0cmrj9sz-inspircd-3.9.0/var/run/inspircd.pid', exiting.
```

So if you don’t specify all the paths in the config, it will try to write to the out path as if it’s `/`.
