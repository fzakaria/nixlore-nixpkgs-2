From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openjdk11: package is huger than expected
Date: Tue, 17 Nov 2020 16:27:33 +0000
Message-ID: <104038.c729043128@nixpkgs.nixlore.dev>
In-Reply-To: <104038@nixpkgs.nixlore.dev>
References: <104038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104038#issuecomment-729043128
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built with
```diff
-      "--with-native-debug-symbols=internal"
+      "--with-debug-level=release"
+      "--disable-debug-symbols"
+      "--with-native-debug-symbols=none"
```

No difference in size
```
upstream_nix on  master [!] took 17m 35s λ ./result/bin/jmod extract ./result/lib/openjdk/jmods/java.base.jmod

upstream_nix on  master [!?] λ ls -lah lib/server/libjvm.so
Permissions Size User       Date Modified Name
.rw-rw-r--  258M tsteinbach 17 Nov 10:55  lib/server/libjvm.so
```
