From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.phpfpm` creates a master process for every pool
Date: Mon, 01 Feb 2021 15:17:20 +0000
Message-ID: <111570.c770932090@nixpkgs.nixlore.dev>
In-Reply-To: <111570@nixpkgs.nixlore.dev>
References: <111570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111570#issuecomment-770932090
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@karantan 
I'm against creating only one master pool **by default** because the isolation of the master process is not good in phpfpm. https://git.php.net/?p=php-src.git;a=blobdiff;f=ext/opcache/README;h=d5513c51cea1559ae6016d825c58e31178517fea;hp=693a7b4e3cc0a2a58e74130d0c0a8f37f6fdbbe2;hb=ecba563f2fa1e027ea91b9ee0d50611273852995;hpb=e922d89f667a228e440ef089ba4a81a7eb817816
```diff
--- a/ext/opcache/README
+++ b/ext/opcache/README
@@ -102,6 +102,16 @@ opcache.validate_timestamps (default "1")
        The frequency of the check is controlled by the directive
        "opcache.revalidate_freq".
 
+opcache.validate_permission (default "0")
+       Leads OPcache to check file readability on each access to cached file.
+       This directive should be enabled in shared hosting environment, when few
+       users (PHP-FPM pools) reuse the common OPcache shared memory.
+
+opcache.validate_root (default "0")
+       This directive prevents file name collisions in different "chroot"
+       environments. It should be enabled for sites that may serve requests in
+       different "chroot" environments.
+
 opcache.revalidate_freq (default "2")
        How often (in seconds) to check file timestamps for changes to the shared
        memory storage allocation. ("1" means validate once per second, but only
```
https://ma.ttias.be/mitigating-phps-long-standing-issue-opcache-leaking-sensitive-data/
shows that they don't pay lots of attention. The APCu cache is also in the master process afaik. Also restarts would affect every service.

Maybe these values should be set by default on NixOS?
