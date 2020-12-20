From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnutar: reproducible by default?
Date: Sun, 20 Dec 2020 11:50:34 +0000
Message-ID: <106643.c748597463@nixpkgs.nixlore.dev>
In-Reply-To: <106643@nixpkgs.nixlore.dev>
References: <106643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106643#issuecomment-748597463
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ownership is often set as well. Maybe we should set that also?

@FRidh Do you suggest to do add the following?

``` bash
--owner=0 --group=0 --numeric-owner
```

and add this if and only if `SOURCE_DATE_EPOCH` is set?

Leading to this?

``` bash
TAR_OPTIONS="${SOURCE_DATE_EPOCH:+--mtime="@$SOURCE_DATE_EPOCH" --owner=0 --group=0 --numeric-owner} --sort=name ${TAR_OPTIONS:-}"
```
