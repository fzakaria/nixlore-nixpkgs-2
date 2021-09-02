From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ipfs profile apply hangs after some unclean shutdowns.
Date: Thu, 02 Sep 2021 13:22:52 +0000
Message-ID: <135684.c911677954@nixpkgs.nixlore.dev>
In-Reply-To: <135684@nixpkgs.nixlore.dev>
References: <135684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135684#issuecomment-911677954
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to debug further and didn't get far:

```
% ipfs --timeout 10s -D --local config profile apply server --dry-run
2021-09-02T13:21:15.151Z	DEBUG	cmd/ipfs	ipfs/main.go:130	config path is /var/lib/ipfs
Error: context deadline exceeded
```

So `--timeout` works but fails the command. Maybe we can just try to run this command for now, ignoring failures. At least it won't indefinitely block startup. No matter what args I give I can't get any more than that first log message.
