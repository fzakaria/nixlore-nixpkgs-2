From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] publicsuffix-list: 2019-05-24 -> 2021-09-03
Date: Tue, 16 Nov 2021 14:47:34 +0000
Message-ID: <136680.c970345566@nixpkgs.nixlore.dev>
In-Reply-To: <136680@nixpkgs.nixlore.dev>
References: <136680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136680#issuecomment-970345566
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broke `libpsl`'s tests. Looks like `.sh` changed domain status?

```
$ nix build -f. -L libpsl
...
libpsl> FAIL: test-is-public-builtin
...
libpsl> have 9184 suffixes and 8 exceptions
libpsl> psl_is_public_suffix(whatever.platform.sh)=0 (expected 1)
libpsl> psl_is_public_suffix(.platform.sh)=0 (expected 1)
libpsl> psl_is_public_suffix2(whatever.platform.sh, NO_STAR_RULE)=0 (expected 1)
libpsl> psl_is_public_suffix2(.platform.sh, NO_STAR_RULE)=0 (expected 1)
libpsl> psl_builtin_file_time()=1
libpsl> psl_builtin_sha1sum()=a596eaf9f72870f1e0c6ffa89eaa12252aab2ccc
```
