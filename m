From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-index: 0.1.3 -> 0.1.4
Date: Fri, 13 Jan 2023 14:59:10 +0000
Message-ID: <210529.c1381983220@nixpkgs.nixlore.dev>
In-Reply-To: <210529@nixpkgs.nixlore.dev>
References: <210529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210529#issuecomment-1381983220
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
results/nix-index/bin/nix-index
+ querying available packages
+ generating index: 72613 paths found :: 24232 paths not in binary cache :: 17771 paths in queue  
Error: fetching the file listing for store path '/nix/store/siv7varixjdfjs17i3qfrvyc072rx55j-ia-writer-duospace-20180721' failed
Caused by: response to GET 'http://cache.nixos.org/siv7varixjdfjs17i3qfrvyc072rx55j.ls' failed to parse (response saved to /run/user/1000/file_listing.json)
Caused by: expected value at line 1 column 1
+ generating index: 94564 paths found :: 24710 paths not in binary cache :: 00000 paths in queue 
+ wrote index of 51,504,362 bytes
```
The content at /run/user/1000/file_listing.json seems is in a non-ascii format so hard to know what went wrong but it's probably a transient network error so fine to merge.
