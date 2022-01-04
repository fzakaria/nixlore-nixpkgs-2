From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] [staging] fetchFromGitHub: name source with content intristic to the value
Date: Tue, 04 Jan 2022 16:41:20 +0000
Message-ID: <153386.c1004974093@nixpkgs.nixlore.dev>
In-Reply-To: <153386@nixpkgs.nixlore.dev>
References: <153386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153386#issuecomment-1004974093
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a tangential note, fetching from multiple sources is becoming a much more rare occurrence:
```
$ rg urls | wc -l
818
```

I understand there's also plans to incorporate ipfs and other means of referring to nix store objects, but we should also be aware that for every current usage of multiple sources, there's 40 other usages of fetchFromGitHub, each potentially having unknown realization problems until a system which doesn't have the stale references attempts to download the sources.
