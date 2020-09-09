From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openvpn: path now requires conversion to a string
Date: Wed, 09 Sep 2020 11:44:23 +0000
Message-ID: <97438.c689507581@nixpkgs.nixlore.dev>
In-Reply-To: <97438@nixpkgs.nixlore.dev>
References: <97438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97438#issuecomment-689507581
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nathandao The simplest way would be to rebuild your system directly from this branch (which is based on nixos-unstable with my commit added on top). You can do that with:

```
$ sudo nixos-rebuild (boot|switch) -I nixpkgs=https://api.github.com/repos/NixOS/nixpkgs/tarball/pull/97438/head
```

Slightly more involved would require that you have a local nixpkgs checkout on your machine. You could then create a new branch that uses the exact nixpkgs revision you want to use, checkout this PR locally, cherry-pick the change to your branch and rebuild with:

```
$ sudo nixos-rebuild (boot|switch) -I nixpkgs=/path/to/your/checkout
```
