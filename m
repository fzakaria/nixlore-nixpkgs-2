From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nextcloud Maps doesn't load all assets
Date: Mon, 17 Aug 2020 18:14:49 +0000
Message-ID: <95704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95704
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When installing [Nextcloud maps](https://apps.nextcloud.com/apps/maps), you get an error like this:

```
Aug 13 18:48:05 files Nextcloud[4330]: {"reqId":"8Re3vcyJtydRhGQM1YTU","level":3,"time":"2020-08-13T16:48:05+00:00","remoteAddr":"2003:df:6f18:2500:4fd9:5b6c:89be:b87c","user":"fe2e66ac-08a0-103a-995b-d909063d475d","app":"lib","method":"GET","url":"/apps/maps/","message":"ResourceLocator can not find a web root (root: /var/lib/nextcloud/store-apps/maps, file: css/maps/4d3b-14bb-style.css?v=966826b4e0c8f3f79aed96cd8fa5a4a3, webRoot: , throw: true)","userAgent":"Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/84.0.4147.89 Safari/537.36","version":"19.0.1.1"}
```

This happens because the CSS files land in `/var/lib/nextcloud/data/{instanceid}` rather than `/var/lib/nextcloud/store-apps` which is the resource-root for imperatively installed plugins.

**To Reproduce**
Steps to reproduce the behavior:
1. Install Nextcloud19 via `services.nextcloud.enable = true;`
2. Install the Maps application

**Expected behavior**
The CSS files should land in the appropriate location

**Additional context**
https://github.com/NixOS/nixpkgs/pull/95508#issuecomment-674520643, https://github.com/NixOS/nixpkgs/issues/95293#issuecomment-673591486

**Affected versions**
Reproducible on NixOS `master` and `release-20.03`. This is most likely a packaging error on our side, so I don't think this is a regression.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95704
