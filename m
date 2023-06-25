From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim: extra module mangling to prevent runtime dependence
Date: Sun, 25 Jun 2023 13:58:48 +0000
Message-ID: <239474.rc1241195847@nixpkgs.nixlore.dev>
In-Reply-To: <239474.patch.a31a4c4df87b@nixpkgs.nixlore.dev>
References: <239474@nixpkgs.nixlore.dev> <239474.patch.a31a4c4df87b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239474#discussion_r1241195847
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/nim/extra-mangling.patch b/pkgs/development/compilers/nim/extra-mangling.patch
> @@ -0,0 +1,48 @@
> [...]
> +     let c = rel[i]
> +     case c
> +-    of 'a'..'z':
> +-      result.add c
> ++    of 'a'..'m':
> ++      result.add char(c.uint8 + 13)
> ++    of 'n'..'z':
> ++      result.add char(c.uint8 - 13)

```suggestion
+    of 'a'..'m', 'A..M':
+      result.add char(c.uint8 + 13)
+    of 'n'..'z', 'N..Z':
+      result.add char(c.uint8 - 13)
```
