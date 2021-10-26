From: "pmeiyu" <pmeiyu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use the correct JAVA_HOME value
Date: Tue, 26 Oct 2021 10:00:48 +0000
Message-ID: <142938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142938
X-GitHub-Login: pmeiyu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We create a weird symlink (`$out/lib/src.zip`) in the `jdk` package.  I guess that symlink is only needed if `$JAVA_HOME` is set to `$pkgs.jdk` rather than the correct `$pkgs.jdk.home` or `$pkgs.jdk/lib/openjdk`.

`grep JAVA_HOME -r` shows many `JAVA_HOME` variables in the nixpkgs repository are incorrectly set to `$pkgs.jdk`.  Should we change these variables to `$pkgs.jdk.home` and delete `$out/lib/src.zip` from `jdk` package?

References:
- [What is correct location of src.zip file in JDK?](https://stackoverflow.com/questions/61114268/what-is-correct-location-of-src-zip-file-in-jdk)
- [#95081](https://github.com/NixOS/nixpkgs/pull/95081) openjdk11: add src.zip for IDEs
- [#140257](https://github.com/NixOS/nixpkgs/pull/140257#discussion_r732611278) openjdk17: init at 17.0.1+12

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142938
