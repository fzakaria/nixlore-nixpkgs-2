From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdal: 2.2.0 -> 2.3.0
Date: Tue, 17 Aug 2021 17:55:12 +0000
Message-ID: <134436.c900512050@nixpkgs.nixlore.dev>
In-Reply-To: <134436@nixpkgs.nixlore.dev>
References: <134436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134436#issuecomment-900512050
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This upgrade breaks `cloudcompare` with compile error:

```
/build/source/plugins/core/IO/qPDALIO/src/LASFilter.cpp:1360:24: error: 'class pdal::LasHeader' has no member named 'incompatibleSrs'
 1360 |     else if (lasHeader.incompatibleSrs())
      |                        ^~~~~~~~~~~~~~~
```

Arch users also found this in: https://github.com/bartoszek/AUR-cloudcompare/issues/7

They have a [patch](https://github.com/bartoszek/AUR-cloudcompare/commit/cc9d6156ed26439c85ba99c0f78cc3b53f051627#diff-e5be17aea70f016bad1977e5927a801f37f37a4ddf4f079ca3f2cb98cd538b23) which is picked from here: https://github.com/CloudCompare/CloudCompare/pull/1478 which isn't in a release yet.

I'll `fetchpatch` it.
