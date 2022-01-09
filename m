From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix loading of libcrypto when using salt-ssh
Date: Sun, 09 Jan 2022 18:22:22 +0000
Message-ID: <153529.rc780815581@nixpkgs.nixlore.dev>
In-Reply-To: <153529.patch.7efd6c8260ad@nixpkgs.nixlore.dev>
References: <153529@nixpkgs.nixlore.dev> <153529.patch.7efd6c8260ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153529#discussion_r780815581
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/salt/fix-libcrypto-loading.patch b/pkgs/tools/admin/salt/fix-libcrypto-loading.patch
> @@ -1,13 +1,13 @@
> [...]
>       """
> --    return cdll.LoadLibrary(_find_libcrypto())
> -+    return cdll.LoadLibrary('@libcrypto@')
> ++    try:
> ++        return cdll.LoadLibrary('@libcrypto@')
> ++    except OSError:
> ++        pass
> +     return cdll.LoadLibrary(_find_libcrypto())

Why not?
```suggestion
+    try:
+        return cdll.LoadLibrary('@libcrypto@')
+    except OSError:
+        return cdll.LoadLibrary(_find_libcrypto())
```
