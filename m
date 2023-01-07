From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Sat, 07 Jan 2023 12:46:12 +0000
Message-ID: <201859.c1374469614@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1374469614
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, with #209470 we don't have any other package depending on `scons_3_0_1`, so we can drop it.

`scons_3_1_1` is still used by some older versions of `mongo` and `swift-im`. `swift-im` will be removed in #209369, while the only version of `mongo` that needs `scons_3_1_1` with `python2` is the `mongodb-4_0` it seems.

Edit: dropped `scons_3_0_1` in #209470. If someone prefers to do this in a separate PR I can change it, but I don't think it is necessary.
Edit 2: `mongodb-4_0` dropped in #209191, so after #209369 is merged we can simply set `scons_3_1_1` to default to `python3`.
