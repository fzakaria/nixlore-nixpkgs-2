From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Wed, 14 Dec 2022 21:09:14 +0000
Message-ID: <201859.c1352180307@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1352180307
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't Python 2.7.18.5 affected by CVE-2022-37454 and [CVE-2022-45061](https://github.com/advisories/GHSA-2mp6-9mjc-p6jg)? See https://pythoninsider.blogspot.com/2022/12/python-3111-3109-3916-3816-3716-and.html.

Python 2.7 has no SHA-3 support in its `hashlib`, so CVE-2022-37454 doesn't apply to it. From the [docs](https://docs.python.org/3/library/hashlib.html):

```
New in version 3.6: SHA3 (Keccak) and SHAKE constructors sha3_224(), sha3_256(), sha3_384(), sha3_512(), shake_128(), shake_256().
```

CVE-2022-45061 probably affects it. I think @mweinelt said that Ubuntu patched it. However it is only a DoS issue, so I am not that worried for `release-22.11` purposes. Also I think ActiveState will patch it soon(TM), but I will open an issue later if they don't.

> I filed a PR: #206130

Let's focus in getting this merged instead.
