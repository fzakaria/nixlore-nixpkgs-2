From: "dcecile" <dcecile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: watchman: huge closure with `boost.dev` dependence
Date: Mon, 01 Jan 2024 03:27:50 +0000
Message-ID: <248660.c1873129651@nixpkgs.nixlore.dev>
In-Reply-To: <248660@nixpkgs.nixlore.dev>
References: <248660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248660#issuecomment-1873129651
X-GitHub-Login: dcecile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking with `2023.08.14.00`, the GCC dependency is gone, bringing the package size down to 277.6M:

```sh
$ nix path-info -Sh nixpkgs#watchman 
evaluating derivation 'flake:nixpkgs#watchman'/nix/store/jsci9hsfbxiyvanr09y2jv1xmplxa6jd-watchman-2023.08.14.00	 277.6M

$ nix path-info -rsh nixpkgs#watchman | sort -hk2 | tail -3
/nix/store/9y8pmvk8gdwwznmkzxa6pwyah52xy3nk-glibc-2.38-27          	  28.8M
/nix/store/l77dphhwcw7j5k5kqxw1rqxbvhszgaw7-icu4c-73.2             	  37.7M
/nix/store/h1r04r2cay50i5k96b3miw27v8r9zwkr-boost-1.81.0-dev       	 145.1M
```
