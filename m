From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/paperless-ng: Fix /proc access for service
Date: Sun, 29 Aug 2021 10:30:59 +0000
Message-ID: <136092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136092
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit `nixos/paperless-ng: fix /proc access for service` fixes the following non critical error which can be triggered by running the test:
```
paperless-ng[1014]: Traceback (most recent call last):
paperless-ng[1014]:   File "/nix/store/sy7x6pr0kykqxjiq1jc6l2vyv712pd5c-python3.9-psutil-5.8.0/lib/python3.9/site-packages/psutil/_common.py", line 403, in wrapper
paperless-ng[1014]:     return cache[key]
paperless-ng[1014]: KeyError: (('/proc',), frozenset())
paperless-ng[1014]: During handling of the above exception, another exception occurred:
...
paperless-ng[1014]: FileNotFoundError: [Errno 2] No such file or directory: '/proc/stat'
```

cc @flakebi @em0lar

###### Things done
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change

---
GitHub: https://github.com/NixOS/nixpkgs/pull/136092
base-commit: 9e8fcb0184170a97b4d0a933783bd7c83aff2ab2
