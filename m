From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: z3 has gcc as unnecessary runtime dependency
Date: Mon, 19 Apr 2021 21:35:27 +0000
Message-ID: <119876.c822801390@nixpkgs.nixlore.dev>
In-Reply-To: <119876@nixpkgs.nixlore.dev>
References: <119876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119876#issuecomment-822801390
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note the `-lib` in `gcc-10.2.0-lib`. The runtime dependency is on `gcc-unwrapped.lib`. This *is* the “something smaller” that provides `libstdc++.so.6`. As you can see, it’s 5.7 MiB, essentially all of which is

```
-r-xr-xr-x  2 root root 1903088 Dec 31  1969 libstdc++.so.6.0.28
-r-xr-xr-x  2 root root 1196232 Dec 31  1969 libasan.so.6.0.0
-r-xr-xr-x  2 root root 1102024 Dec 31  1969 libtsan.so.0.0.0
-r-xr-xr-x  2 root root  372960 Dec 31  1969 liblsan.so.0.0.0
-r-xr-xr-x  2 root root  365080 Dec 31  1969 libubsan.so.1.0.0
-r-xr-xr-x  2 root root  292720 Dec 31  1969 libquadmath.so.0.0.0
-r-xr-xr-x  2 root root  244400 Dec 31  1969 libgomp.so.1.0.0
-r-xr-xr-x  2 root root  142032 Dec 31  1969 libcc1.so.0.0.0
-r--r--r--  2 root root  112768 Dec 31  1969 libgcc_s.so.1
-r-xr-xr-x  2 root root  100320 Dec 31  1969 libitm.so.1.0.0
-r-xr-xr-x  2 root root   30576 Dec 31  1969 libatomic.so.1.2.0
-r-xr-xr-x  2 root root   14192 Dec 31  1969 libssp.so.0.0.0
```

This is not `gcc` or `gcc-unwrapped.out`, which is much larger (166.8 MiB). I don’t think there’s a bug here.
