From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: introduce -frandom-seed
Date: Mon, 14 Dec 2020 17:39:48 +0000
Message-ID: <102251.c744598551@nixpkgs.nixlore.dev>
In-Reply-To: <102251@nixpkgs.nixlore.dev>
References: <102251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102251#issuecomment-744598551
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the hash is enough:
```
/tmp 
$  cat foo.nix
with import <nixpkgs> {};
runCommand "foo" {} ''
  local foo=${sl}; echo ''${foo##*/} > $out
''

/tmp 
$  nix-build foo.nix
these derivations will be built:
  /nix/store/zhb7sp79ijsq6cx68dah18qd3jcsfi8x-foo.drv
building '/nix/store/zhb7sp79ijsq6cx68dah18qd3jcsfi8x-foo.drv'...
/nix/store/6gj5v1vh6n8c3djf7csqshbvsbhigb22-foo
                                                                                                                                                                                              
/tmp 
$  cat result
zbylvjxqs1qvw25n655sg6vly1rb2wfk-sl-5.05
                                                                                                                                                                                              
/tmp 
$  nix-store -q --references ./result
/nix/store/zbylvjxqs1qvw25n655sg6vly1rb2wfk-sl-5.05
                                                                                                                                                                                              

```
