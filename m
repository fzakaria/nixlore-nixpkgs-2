From: "sagehane" <sagehane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isync: Disable the XOAUTH2 support by default as it caused regressions
Date: Sun, 18 Jun 2023 14:53:26 +0000
Message-ID: <235959.c1596175212@nixpkgs.nixlore.dev>
In-Reply-To: <235959@nixpkgs.nixlore.dev>
References: <235959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235959#issuecomment-1596175212
X-GitHub-Login: sagehane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on the unstable branch and for the past 12 days or so, I've been having issues with using mbsync on one of the two mailservers I use. A different mail client I use works perfectly fine so it left me quite confused. I'm thinking this or the PR before it introduced the breakage as my `mbsync` file hasn't been modified since the end of April.

Here's my config and the issue I face:

Config:
```
IMAPStore personal-far
Host <redacted>
User <redacted>
PassCmd <redacted>
SSLType IMAPS
SSLVersions TLSv1.3

Channel personal
Far :personal-far:
Near :personal-near:
Patterns *
Create Both
Expunge Both
SyncState *
```
Error:
```sh-session
$ mbsync personal
C: 0/1  B: 0/0  F: +0/0 *0/0 #0/0  N: +0/0 *0/0 #0/0
Socket error from mail.<mailserver domain> (<ip address of mailserver>:993): Connection reset by peer
C: 1/1  B: 0/0  F: +0/0 *0/0 #0/0  N: +0/0 *0/0 #0/0
```
Worth noting is that the other mailserver I connect to essentially has the exact same setup and I don't have any issues with it.

Is there any other info I can provide? Sorry if this was the wrong place to ask in the first place.
