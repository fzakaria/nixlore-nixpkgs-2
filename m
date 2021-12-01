From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] Darwin stdenv bump LLVM to 11
Date: Wed, 01 Dec 2021 13:58:55 +0000
Message-ID: <126411.c983666654@nixpkgs.nixlore.dev>
In-Reply-To: <126411@nixpkgs.nixlore.dev>
References: <126411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126411#issuecomment-983666654
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `mariadb-client` needs a fix:

```
$ nix build -f. --no-link mariadb-client -L
mariadb-client> unpacking sources
mariadb-client> unpacking source archive /nix/store/zk6b3f70aqyxd8pasyvzl9knmwja24cj-mariadb-10.6.5.tar.gz
mariadb-client> source root is mariadb-10.6.5
mariadb-client> setting SOURCE_DATE_EPOCH to timestamp 1636142613 of file mariadb-10.6.5/wsrep-lib/wsrep-API/v26/wsrep_uuid.c
mariadb-client> patching sources
mariadb-client> mv: cannot stat 'storage/mroonga/version': No such file or directory
```
