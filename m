From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Standardize "Mavenization" for all Gradle Builds
Date: Tue, 21 Dec 2021 08:37:20 +0000
Message-ID: <151524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151524
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When you search for ["mavenize" (6 hits)](https://github.com/NixOS/nixpkgs/search?q=mavenize) or ["mavenizes" (8 hits)](https://github.com/NixOS/nixpkgs/search?q=mavenizes) in Nixpkgs you'll find duplicated code.

It's usually something like

```
find $GRADLE_USER_HOME/caches/modules-2 -type f -regex '.*\.\(jar\|pom\)' \
  | perl -pe 's#(.*/([^/]+)/([^/]+)/([^/]+)/[0-9a-f]{30,40}/([^/\s]+))$# ($x = $2) =~ tr|\.|/|; "install -Dm444 $1 \$out/$x/$3/$4/$5" #e' \
  | sh
```

but there are some variations. "Mavenizing" a Gradle cache should be standardized accross Nixpkgs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/151524
