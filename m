From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin-classic.src: fix sha
Date: Wed, 05 Jan 2022 09:11:56 +0000
Message-ID: <153568.c1005506360@nixpkgs.nixlore.dev>
In-Reply-To: <153568@nixpkgs.nixlore.dev>
References: <153568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153568#issuecomment-1005506360
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build bitcoin-classic bitcoind-classic

The change happens in `src/clientversion.cpp`:
```diff
41c41
< #define GIT_COMMIT_ID "9fed699949f7"
---
> #define GIT_COMMIT_ID "9fed699949f7e"
```
So [`export-subst`](https://git-scm.com/docs/gitattributes#_export_subst) is probably the reason (see also #84312):

https://github.com/bitcoinclassic/bitcoinclassic/blob/v1.3.8uahf/src/clientversion.cpp#L38-L42
https://github.com/bitcoinclassic/bitcoinclassic/blob/v1.3.8uahf/.gitattributes
https://github.com/bitcoinclassic/bitcoinclassic/archive/refs/tags/v1.3.8uahf.tar.gz
