From: "baptistepottier" <baptistepottier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Naming of `datadog_trace` instead of `ddtrace` in PHP Extensions
Date: Wed, 16 Aug 2023 19:06:04 +0000
Message-ID: <249599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249599
X-GitHub-Login: baptistepottier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
php is unable to find datadog-trace.so (and it's normal)

### Steps To Reproduce
Steps to reproduce the behavior:
1. create a shell with php and datadog_trace extension
php.withExtensions ({ enabled, all }: with all; [ xdebug curl opcache openssl datadog_trace])
2. run nix-shell and run php -v
3. it display "Warning: PHP Startup: Unable to load dynamic library '/nix/store/qi72nhxwvbysg35nbvf89q3ywad46xyc-php-datadog_trace-0.89.0/lib/php/extensions/datadog_trace.so' (tried: /nix/store/........;" and the extension isnt' loaded


### Additional context
the extension is well installed but php configuration is looking for a wrong one (the original should be named ddtrace.so and the package is looking for datadog_trace.so

### Notify maintainers

@drupol

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249599
