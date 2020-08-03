From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pjsip: split outputs to reduce closure
Date: Mon, 03 Aug 2020 07:47:18 +0000
Message-ID: <94560.c667865729@nixpkgs.nixlore.dev>
In-Reply-To: <94560@nixpkgs.nixlore.dev>
References: <94560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94560#issuecomment-667865729
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it matter in this case? It seems that pjsip is compiled as a static library (why?) and that therefore packages that use pjsip as a library dependency do not have pjsip in their closure:

```
$ nix-store -qR mumsi | grep pjsip
$
```
