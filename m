From: "hgl" <hgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nftables: add redirect for /etc/hosts to checkRuleset
Date: Tue, 15 Oct 2024 09:15:59 +0000
Message-ID: <241680.c2413342175@nixpkgs.nixlore.dev>
In-Reply-To: <241680@nixpkgs.nixlore.dev>
References: <241680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241680#issuecomment-2413342175
X-GitHub-Login: hgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if this option can be used for `include`s? I tried something like this

```nix
networking.nftables.tables.foo.content = ''
  include "/var/lib/foo/foo.nft"
'';


networking.nftables.checkRulesetRedirects = {
  "/var/lib/foo/foo.nft" = ./foo.nft;
};
```
and build failed with

```
ruleset.conf:99:3-33: Error: File not found: /var/lib/foo/foo.nft
  include "/var/lib/foo/foo.nft"
  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
```
I can't directly include the store file because this file needs to be updated periodically at runtime.


I also tried
```
networking.nftables.checkRulesetRedirects = {
  "/var/lib/foo" = ./;
};
```
Same error.
