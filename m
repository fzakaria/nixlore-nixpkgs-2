From: "tg-x" <tg-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot download exodus
Date: Thu, 01 Sep 2022 15:20:43 +0000
Message-ID: <189292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189292
X-GitHub-Login: tg-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build *exodus*

### Build log
```
trying https://downloads.exodus.io/releases/exodus-linux-x64-22.7.29.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0    16    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 403
error: cannot download source from any mirror
```

### Additional context

They filter requests based on User-Agent:

```
> curl -I https://downloads.exodus.io/releases/exodus-linux-x64-22.7.29.zip
HTTP/2 403
date: Thu, 01 Sep 2022 15:10:18 GMT
content-type: text/plain; charset=UTF-8
content-length: 16
x-frame-options: SAMEORIGIN
referrer-policy: same-origin
cache-control: private, max-age=0, no-store, no-cache, must-revalidate, post-check=0, pre-check=0
expires: Thu, 01 Jan 1970 00:00:01 GMT
strict-transport-security: max-age=15552000; includeSubDomains; preload
server: cloudflare
```

```
> curl -I -AMozilla https://downloads.exodus.io/releases/exodus-linux-x64-22.7.29.zip
HTTP/2 301
date: Thu, 01 Sep 2022 15:10:25 GMT
location: https://downloads.exodus.com/releases/exodus-linux-x64-22.7.29.zip
cache-control: max-age=3600
expires: Thu, 01 Sep 2022 16:10:25 GMT
strict-transport-security: max-age=15552000; includeSubDomains; preload
server: cloudflare
```

The URL they redirect to does not have the User-Agent filter, so this could be used directly instead:

```
> curl -I https://downloads.exodus.com/releases/exodus-linux-x64-22.7.29.zip
HTTP/2 200
date: Thu, 01 Sep 2022 15:16:06 GMT
content-type: application/zip
content-length: 187659649
last-modified: Fri, 29 Jul 2022 03:07:37 GMT
...
```

### Notify maintainers
@mmahut
@rople380
@ryantm

---
GitHub: https://github.com/NixOS/nixpkgs/issues/189292
