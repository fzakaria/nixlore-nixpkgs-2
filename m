From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fulcrum: init at 1.6.0
Date: Wed, 02 Feb 2022 11:31:12 +0000
Message-ID: <157687.r870405866@nixpkgs.nixlore.dev>
In-Reply-To: <157687@nixpkgs.nixlore.dev>
References: <157687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157687#pullrequestreview-870405866
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prints a bunch of `/nix/store/2kh3c4v2vf6d6xg6c9n8zvfpwf3zzwca-bash-5.1-p12/bin/bash: line 1: git: command not found` during build but finishes successfully. Seems to use the system librocksdb despite the documentation suggesting that you need to explicitly tell it not to use the bundled static library. `Fulcrum --help` runs fine, however the admin script doesn't:
```
$ ./result/bin/FulcrumAdmin
/usr/bin/env: ‘python3’: No such file or directory
```
