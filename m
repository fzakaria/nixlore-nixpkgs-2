From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] netbox: 3.3.9 -> 3.4.7, netbox_3_3: init at 3.3.10, RFC42-style options, more tests
Date: Sun, 12 Mar 2023 16:35:42 +0000
Message-ID: <206983.c1465243094@nixpkgs.nixlore.dev>
In-Reply-To: <206983@nixpkgs.nixlore.dev>
References: <206983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206983#issuecomment-1465243094
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Redis is failing to build for me:
```
> !!! WARNING The following tests failed:
       >
       > *** [err]: AOF will open a temporary INCR AOF to accumulate data until the first AOFRW success when AOF is dynamically enabled in tests/integration/aof-multi-part.tcl
       > Expected 'file appendonly.aof.2.base.rdb seq 2 type b' to be equal to 'file appendonly.aof.1.base.rdb seq 1 type b' (context: type source line 125 file /build/redis-7.0.9/tests/support/aofmanifest.tcl cmd {assert_equal [lindex $lines $i] [lindex $content $i]} proc ::assert_aof_manifest_content level 2)
       > Cleanup: may take some time... OK
       For full logs, run 'nix log /nix/store/68a2mzcsidqb8h4kz153c31c0drwj7hm-redis-7.0.9.drv'.
error: builder for '/nix/store/68a2mzcsidqb8h4kz153c31c0drwj7hm-redis-7.0.9.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/bkzshfakd85403dj97dh9c7ark208zm7-python3.10-django-redis-5.2.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/190g51x83kzjy362yaz7k8z8vhzj513j-netbox-3.4.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fap8zc20jsq341yccf2f8ncywdd99gfm-review-shell.drv' failed to build
```
