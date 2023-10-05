From: "chasecaleb" <chasecaleb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postman cannot be downloaded from nixpkgs.
Date: Thu, 05 Oct 2023 18:26:50 +0000
Message-ID: <259147.c1749432533@nixpkgs.nixlore.dev>
In-Reply-To: <259147@nixpkgs.nixlore.dev>
References: <259147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259147#issuecomment-1749432533
X-GitHub-Login: chasecaleb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is also the case for nixos-unstable as well, where postman is version 10.18.6. Based on [their release notes](https://www.postman.com/release-notes/postman-app/), the latest version as of today (10/5/2023) is 10.18.10. Downloading that works: https://dl.pstmn.io/download/version/10.18.10/linux64

I tried every 10.18.x version and the only one found is 10.18.10... so unfortunately I suspect they decided to stop hosting old versions. I'm sure this has come up with other packages before, so what pattern(s) does nixpkgs use for dealing with this? I imagine postman using an unfree license makes this even more complicated.
```
for i in {0..10}; do echo "$i"; curl -v https://dl.pstmn.io/download/version/10.18.$i/linux64 2>&1 | grep "< HTTP/2"; done                                                                       ~/nix-config
0
< HTTP/2 404 
1
< HTTP/2 404 
2
< HTTP/2 404 
3
< HTTP/2 404 
4
< HTTP/2 404 
5
< HTTP/2 404 
6
< HTTP/2 404 
7
< HTTP/2 404 
8
< HTTP/2 404 
9
< HTTP/2 404 
10
grep: (standard input): binary file matches
```
---

P.S. Should someone should reach out to Postman to point out the impact this caused, ask if it's intentional, and kindly ask if they'll reconsider? I think opening an issue on https://github.com/postmanlabs/postman-app-support is the right way.
