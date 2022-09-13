From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CheckMeta does not work
Date: Tue, 13 Sep 2022 22:47:16 +0000
Message-ID: <191124.c1246022957@nixpkgs.nixlore.dev>
In-Reply-To: <191124@nixpkgs.nixlore.dev>
References: <191124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191124#issuecomment-1246022957
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you provide a minimal reproducer? That much seems to work fine for me:
```nix
with import <nixpkgs> { config.checkMeta = true; };
runCommand "foo" {
  meta.description = true;
} ""
```
```
error: Package ‘foo’ in /home/n/foo.nix:3 has an invalid meta attrset:
       	 - key 'description' has a value 1 of an invalid type bool; expected string, refusing to evaluate.
```
