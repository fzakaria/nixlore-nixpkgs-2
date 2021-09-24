From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python39Packages.pytest-xdist is non-deterministic
Date: Fri, 24 Sep 2021 08:48:16 +0000
Message-ID: <139292.c926457714@nixpkgs.nixlore.dev>
In-Reply-To: <139292@nixpkgs.nixlore.dev>
References: <139292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139292#issuecomment-926457714
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the only change is timestamp difference:

```
--- /dev/fd/63  2021-09-24 09:46:15.642812835 +0100
+++ /dev/fd/62  2021-09-24 09:46:15.642812835 +0100
@@ -1,5 +1,5 @@
 magic b'610d0d0a'
-moddate b'bd103561' (Sun Sep  5 19:47:25 2021)
+moddate b'ae814d61' (Fri Sep 24 08:43:42 2021)
```

Python-3.9 should already honor `SOURCE_DATE_EPOCH`. I wonder why it does not work here.
