From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.opcache: remove flaky test on darwin
Date: Thu, 09 Feb 2023 17:18:16 +0000
Message-ID: <215539.c1424542685@nixpkgs.nixlore.dev>
In-Reply-To: <215539@nixpkgs.nixlore.dev>
References: <215539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215539#issuecomment-1424542685
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
FAILED TEST SUMMARY
---------------------------------------------------------------------
Bug #66338 (Optimization binding of class constants is not safely opcacheable) [tests/bug66338.phpt]
Bug #78106: Path resolution fails if opcache disabled during request [tests/bug78106.phpt]
ISSUE #115 (path issue when using phar) [tests/issue0115.phpt]
ISSUE #149 (Phar mount points not working this OPcache enabled) [tests/issue0149.phpt]
revalidate_path 01: OPCache must cache only resolved real paths when revalidate_path is set [tests/revalidate_path_01.phpt]
=====================================================================
make: *** [Makefile:133: test] Error 1
error: builder for '/nix/store/niv042q5y701gz7jyjz16gcpgjn09793-php-opcache-8.1.15.drv' failed with exit code 2;
       last 10 log lines:
       > =====================================================================
       > FAILED TEST SUMMARY
       > ---------------------------------------------------------------------
       > Bug #66338 (Optimization binding of class constants is not safely opcacheable) [tests/bug66338.phpt]
       > Bug #78106: Path resolution fails if opcache disabled during request [tests/bug78106.phpt]
       > ISSUE #115 (path issue when using phar) [tests/issue0115.phpt]
       > ISSUE #149 (Phar mount points not working this OPcache enabled) [tests/issue0149.phpt]
       > revalidate_path 01: OPCache must cache only resolved real paths when revalidate_path is set [tests/revalidate_path_01.phpt]
       > =====================================================================
       > make: *** [Makefile:138: test] Error 1
       For full logs, run 'nix log /nix/store/niv042q5y701gz7jyjz16gcpgjn09793-php-opcache-8.1.15.drv'.
```

Amazing, those are the ones covered in #215004...
