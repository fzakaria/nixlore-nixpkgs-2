From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opensearch: init at 2.5.0
Date: Tue, 31 Jan 2023 17:59:12 +0000
Message-ID: <175000.rc1092298451@nixpkgs.nixlore.dev>
In-Reply-To: <175000.patch.14a114606a66@nixpkgs.nixlore.dev>
References: <175000@nixpkgs.nixlore.dev> <175000.patch.14a114606a66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175000#discussion_r1092298451
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/opensearch/opensearch-home-fix.patch b/pkgs/servers/search/opensearch/opensearch-home-fix.patch
> @@ -0,0 +1,26 @@
> [...]
> +-OPENSEARCH_HOME=`cd "$OPENSEARCH_HOME"; pwd`
> +-
> +-while [ "`basename "$OPENSEARCH_HOME"`" != "bin" ]; do
> +-  OPENSEARCH_HOME=`dirname "$OPENSEARCH_HOME"`
> +-done
> +-OPENSEARCH_HOME=`dirname "$OPENSEARCH_HOME"`
> ++if [ -z "$OPENSEARCH_HOME" ]; then
> ++    echo "You must set the OPENSEARCH_HOME var" >&2

```
❯ OPENSEARCH_HOME=/tmp/opensearch ./result/bin/opensearch-node
could not find java in bundled jdk at /tmp/opensearch/jdk/bin/java
```

So what it actually requires is essentially like a `JAVA_HOME`? But I cannot just pass in for example `openjdk.out`, because it has `bin/java`, but not `jdk/bin/java`.

```
❯ OPENSEARCH_HOME=/nix/store/ch095in4hr481iqv11s55ks9ksl2c49i-openjdk-19.0.1+10/ ./result/bin/opensearch-node
could not find java in bundled jdk at /nix/store/ch095in4hr481iqv11s55ks9ksl2c49i-openjdk-19.0.1+10//jdk/bin/java
```

So then I symlink myself something together, and now I'm stuck here:

````
❯ OPENSEARCH_HOME=/tmp/opensearch ./result/bin/opensearch
Error: Could not find or load main class org.opensearch.tools.java_version_checker.JavaVersionChecker
Caused by: java.lang.ClassNotFoundException: org.opensearch.tools.java_version_checker.JavaVersionChecker
````

What does it take to get this running? I think we really need a small module to encapsulate this requirement.
