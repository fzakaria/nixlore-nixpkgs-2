From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing any gcc version also installs version 10 and defaults to the latter
Date: Sat, 03 Jul 2021 05:39:52 +0000
Message-ID: <127249.c873350474@nixpkgs.nixlore.dev>
In-Reply-To: <127249@nixpkgs.nixlore.dev>
References: <127249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127249#issuecomment-873350474
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisecting once again got me to:
```
There are only 'skip'ped commits left to test.
The first bad commit could be any of:
9cda2f5559bcbc8ca279521561f6096b35c7f07a
0f5c80463176f7b146e8ef1943a3bbd61d4cbaf0
114a9b625386e3ca4e142dce6ce8bcfcabea8fe3
4ad9a97e9678c70ca974c43fe3ef27f0e65af15a
bc23afe5c7fd9095b1e49fccc51a42a18dd220c4
5b74540c5be2ca4c47b61ef9d0776412266addeb
a1cdc2011ed049cf8a7a0f2f7909d401dc8d9457
046f091e0d9853a81ce4d484a75cfa1b5fc9347d
3a50395ef226259694689da92b2fd636476abc67
a036473a0a0c6100fce316e1444fc33ec6674b85
e0f1739c75c5bd2618d90789627b173066656f78
7f3ca3e21a22fd3101b40cadb86899542dec2e35
f083248290fb1268fba1beb8e1c353c4cb39528d
469fd8983276d851c19827cd9e78a89dd53a5914
We cannot bisect more!
bisect run cannot continue any more
```
it seems building gcc is broken during these commits so git bisect can't figure out the exact commit. Looking at the commit diffs:
bc23afe5c7fd9095b1e49fccc51a42a18dd220c4
7f3ca3e21a22fd3101b40cadb86899542dec2e35
seem most likely to me (though I'm not very well versed in whats going on in the gcc derivations and could be totally wrong).

I'll try to get gcc building again during those commits to see if I can track down the actual commit.
