From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsMusl.pkgsStatic.stdenv is broken
Date: Wed, 03 Mar 2021 05:35:43 +0000
Message-ID: <114510.c789446595@nixpkgs.nixlore.dev>
In-Reply-To: <114510@nixpkgs.nixlore.dev>
References: <114510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114510#issuecomment-789446595
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm yeah that's really weird. I'm not sure of the underlying cause, but here's one observable difference:
```
$ nix eval -f . pkgsStatic.pkgsMusl.stdenv.hostPlatform.isStatic
false
$ nix eval -f . pkgsMusl.pkgsStatic.stdenv.hostPlatform.isStatic
true
```
