From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nextcloud: Missing routes
Date: Thu, 13 Aug 2020 00:47:52 +0000
Message-ID: <95293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95293
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Nextcloud tries to load several *.js.map files, but the nginx config redirects the user away.

`/apps/notifications/js/notifications.js` works
`/apps/notifications/js/notifications.js.map` redirects to `/login`

Both files exist in the package:
```
# ls /nix/store/2pr764nihhnqk8l79acnmldmrk17xf6i-nextcloud-19.0.0/apps/notifications/js/
notifications.js  notifications.js.map
```
The map suffix needs to be added here to make them work.
```patch
diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index fc84889b021..e20815a7358 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -570,7 +570,7 @@ in {
                 try_files $uri/ =404;
                 index index.php;
               '';
-              "~ \\.(?:css|js|woff2?|svg|gif)$".extraConfig = ''
+              "~ \\.(?:css|js|woff2?|svg|gif|map)$".extraConfig = ''
                 try_files $uri /index.php$request_uri;
                 add_header Cache-Control "public, max-age=15778463";
                 add_header X-Content-Type-Options nosniff;
```
I also get an endless spinner on the files tab, so the nginx config probably has more places where it is out of sync with the upstream docs.

**To Reproduce**
Steps to reproduce the behavior:
1. Deploy nextcloud
2. Access Browser console
3. Find source map errors

**Expected behavior**
They should be accessible.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Notify maintainers**

@schneefux @bachp @globin @fpletz @ma27 @DavHau

**Metadata**
```json
    "nixpkgs": {
        "branch": "nixos-20.03",
        "description": "A read-only mirror of NixOS/nixpkgs tracking the released channels. Send issues and PRs to",
        "homepage": "https://github.com/NixOS/nixpkgs",
        "owner": "NixOS",
        "repo": "nixpkgs-channels",
        "rev": "674ab2dffa58dab8b6a97a26a0156133dbd90378",
        "sha256": "05psgbg86kvivnch432f1b3xsvn6004hdak92zq8ifrw1hn72f19",
        "type": "tarball",
        "url": "https://github.com/NixOS/nixpkgs-channels/archive/674ab2dffa58dab8b6a97a26a0156133dbd90378.tar.gz",
        "url_template": "https://github.com/<owner>/<repo>/archive/<rev>.tar.gz"
    }
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: nextcloud
# a list of nixos modules affected by the problem
module: nextcloud
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95293
