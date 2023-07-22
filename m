From: "zackelan" <zackelan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker fails to run containers
Date: Sat, 22 Jul 2023 23:03:32 +0000
Message-ID: <244159.c1646687663@nixpkgs.nixlore.dev>
In-Reply-To: <244159@nixpkgs.nixlore.dev>
References: <244159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244159#issuecomment-1646687663
X-GitHub-Login: zackelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The linked PR is not in some channel yet, so the status of this hasn't changed and it doesn't help anyone if more people comment that they still have the problem. Please refrain from commenting that. If the PR has landed and the problem isn't fixed yet, please make you heard.

yes, it has landed, and the problem still isn't fixed. that's why people are commenting.

#244310 backported the change to 23.05. that change [has made it to the release channel](https://nixpk.gs/pr-tracker.html?pr=244310).

looking at [the `release-23.05` commit history](https://github.com/NixOS/nixpkgs/commits/release-23.05?after=0ee595490f5b1d181cccc17928aa250faf4b91c1+34&branch=release-23.05&qualified_name=refs%2Fheads%2Frelease-23.05), that backport went in as `b8f0f72fce33bec8332cb2670d073dcc34684088` on July 19th. 

on a test box running 23.05, which I just upgraded to make sure I've got the latest from the release channel:

```
$ nixos-version
23.05.2162.6da4bc6cb07 (Stoat)
```

[`6da4bc6cb07`](https://github.com/NixOS/nixpkgs/commit/6da4bc6cb07cba1b8e53d139cbf1d2fb8061d967) went in to `release-23.05` yesterday (the 21st). so by all accounts the version on my running system should include the backported patch. and yet:

```
$ docker run alpine sh
http: invalid Host header
```
