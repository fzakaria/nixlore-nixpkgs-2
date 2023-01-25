From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine: fix for updateScript
Date: Wed, 25 Jan 2023 16:52:43 +0000
Message-ID: <208254.r1269740068@nixpkgs.nixlore.dev>
In-Reply-To: <208254@nixpkgs.nixlore.dev>
References: <208254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208254#pullrequestreview-1269740068
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Without fix:
```
Running update for:
 - wine-7.0.1: UPDATING ...
 - wine-7.0.1: ERROR
```
with fix:
```
Running update for:
 - wine-7.0.1: UPDATING ...
 - wine-7.0.1: DONE.
```

I assume that it's intended that we don't automagically bump from 7 -> 8? It needed some manual cleanup anyway #212645.

EDIT: Some boilerplate in the preamble string can be cleaned if you use `writeShellApplication` instead of `writeShellScript`

Reviewed-by: SFrijters <SFrijters@users.noreply.github.com>
