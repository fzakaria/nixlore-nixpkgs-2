From: "Hamled" <Hamled@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetry: 1.4.2 -> 1.5.1
Date: Sat, 08 Jul 2023 19:30:29 +0000
Message-ID: <241458.c1627473440@nixpkgs.nixlore.dev>
In-Reply-To: <241458@nixpkgs.nixlore.dev>
References: <241458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241458#issuecomment-1627473440
X-GitHub-Login: Hamled
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The following patch should fix it:
> 
> ```
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/python-poetry/poetry/pull/8055/commits/a5a6df8d8792a8ae47f1d1b57b439dee3ee4d64f.patch";
> +      hash = "sha256-c2IYrdc2RaGZupRH2n26Rr2eUpDPV87Aw/P3x54j6ts=";
> +    })
> +  ];
> ```

I wasn't able to get this to apply to version 1.4.2 as it was originally made for 1.5.0 I believe. I made a patch has the same changes backported to 1.4.2, but it is untested beyond building the package and running `poetry init`:
```
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/Hamled/poetry/commit/d2802deec588a07626e89da33ad41bb36b885426.patch";
+      hash = "sha256-8Yznjvwz+kg4U+kml/GbodHAKYnvEn86TZfD65j/86A=";
+    })
+  ];
```
