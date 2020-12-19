From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnutar: reproducible by default?
Date: Sat, 19 Dec 2020 17:59:41 +0000
Message-ID: <106643.c748505162@nixpkgs.nixlore.dev>
In-Reply-To: <106643@nixpkgs.nixlore.dev>
References: <106643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106643#issuecomment-748505162
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the good default behaviour might be the following:

``` bash
TAR_OPTIONS="${SOURCE_DATE_EPOCH:+--mtime="@$SOURCE_DATE_EPOCH"} --sort=name ${TAR_OPTIONS:-}"
```

* always sort by name - I think there is no reason why this should hurt anyone
* set mtime only if SOURCE_DATE_EPOCH is set

What do you think?
