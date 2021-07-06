From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ibconfig: 1.7.2 -> 1.7.3 (#127633) causes sslh to be unable to parse configuration files
Date: Tue, 06 Jul 2021 15:24:18 +0000
Message-ID: <129450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129450
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

As seen [upstream](https://github.com/yrutschle/sslh/issues/292) libconfig-1.7.3 removed some functionality which causes sslh to fail to parse config files with the rather cryptic error message:

```
At least one target protocol must be specified.
```

**To Reproduce**
Steps to reproduce the behavior:
1. install sslh from master
2. run it with the included `basic.cfg`

**Expected behavior**
Should function as it did with `libconfig-1.7.2`

**Notify maintainers**
@koral, @fpletz 
This is fixed [upstream](https://github.com/yrutschle/sslh/commit/24e7f46a431b59043bf534eb7cdab76c4ffd595a) but has not been released. The fix does not apply (easily) to the latest released version. 

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/129450
