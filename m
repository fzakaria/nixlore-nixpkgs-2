From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 87.0.4280.88 -> 87.0.4280.141
Date: Thu, 07 Jan 2021 03:06:52 +0000
Message-ID: <108631.c755853237@nixpkgs.nixlore.dev>
In-Reply-To: <108631@nixpkgs.nixlore.dev>
References: <108631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108631#issuecomment-755853237
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran `diffoscope` against `chromedriver.src` from `cache.nixos.org` and against what I just fetched from `https://chromedriver.storage.googleapis.com/87.0.4280.88/chromedriver_linux64.zip`:

```
--- xssshmydphnbbc2hc0r4gmn9ixsf3byx-chromedriver_linux64.zip
+++ chromedriver_linux64.zip
├── zipinfo {}
│ @@ -1,3 +1,3 @@
│  Zip file size: 6121623 bytes, number of entries: 1
│ --rwxr-xr-x  3.0 unx 12405080 bx defN 20-Dec-03 18:14 chromedriver
│ +-rwxr-xr-x  3.0 unx 12405080 bx defN 21-Jan-06 20:30 chromedriver
│  1 file, 12405080 bytes uncompressed, 6121449 bytes compressed:  50.7%
```

Luckily, there isn't any difference between the `chromedriver` executable contained in each version.  It just looks like the timestamp changed....
