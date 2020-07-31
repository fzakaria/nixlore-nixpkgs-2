From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.binwalk: add dependencies
Date: Fri, 31 Jul 2020 16:37:46 +0000
Message-ID: <94268.r459308443@nixpkgs.nixlore.dev>
In-Reply-To: <94268@nixpkgs.nixlore.dev>
References: <94268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94268#pullrequestreview-459308443
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could be wrong about the propagatedBuildInputs and PATH, but I still think it would be preferable to do something like:
```
  makeWrapperArgs = [ "--prefix PATH : ${makeBinPath [ cramfsswap cramfsprogs ]} ';
```
As I have seen large dev closures when propagating native packages.

Fortunately, this doesnt seem to be the case here:
```
$ nix path-info -Sh ./result
/nix/store/6h3cq7dk6g3v0zq235sa8plgafifqv5k-python3.8-binwalk-2.2.0	 160.0M
[nix-shell:/home/jon/.cache/nixpkgs-review/pr-94268]$ nix path-info -Sh ./results/python37Packages.binwalk
/nix/store/xxcdvxp77lzwxp8a4gwkap0qb3rdzrkz-python3.7-binwalk-2.2.0	 157.7M
```
