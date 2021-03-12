From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jruby: Fix JAVA_HOME to support proper jmod support
Date: Fri, 12 Mar 2021 00:23:03 +0000
Message-ID: <116009.c797145606@nixpkgs.nixlore.dev>
In-Reply-To: <116009@nixpkgs.nixlore.dev>
References: <116009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116009#issuecomment-797145606
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here it is broken:
```bash
❯ nix-build -A jruby
these paths will be fetched (21.88 MiB download, 34.48 MiB unpacked):
  /nix/store/lc4pid2m8gf00lkjkzrcvpwxppsnyq1v-jruby-9.2.15.0
copying path '/nix/store/lc4pid2m8gf00lkjkzrcvpwxppsnyq1v-jruby-9.2.15.0' from 'https://cache.nixos.org'...
/nix/store/lc4pid2m8gf00lkjkzrcvpwxppsnyq1v-jruby-9.2.15.0

❯ /nix/store/lc4pid2m8gf00lkjkzrcvpwxppsnyq1v-jruby-9.2.15.0/bin/jruby -e "p Time.now.to_java(java.sql.Date)"

Unhandled Java exception: java.lang.NoClassDefFoundError: java/sql/Date
java.lang.NoClassDefFoundError: java/sql/Date
                toJava at org/jruby/RubyTime.java:1472
```
Here is the fix:
```bash
❯ nix-build -A jruby
/nix/store/48m3lybmx0ar6bxxnvy3ah986ndjj2pk-jruby-9.2.15.0
❯ git rebase -i nixpkgs-unstable
❯ /nix/store/48m3lybmx0ar6bxxnvy3ah986ndjj2pk-jruby-9.2.15.0/bin/jruby -e "p Time.now.to_java(java.sql.Date)"
#<Java::JavaSql::Date:0x6206b4a7>
```
