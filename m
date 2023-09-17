From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: protect wildcards in flags
Date: Sun, 17 Sep 2023 03:45:10 +0000
Message-ID: <255208.rc1328038822@nixpkgs.nixlore.dev>
In-Reply-To: <255208.rc1328030942@nixpkgs.nixlore.dev>
References: <255208@nixpkgs.nixlore.dev> <255208.rc1328030942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255208#discussion_r1328038822
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-binary-wrapper/make-binary-wrapper.sh b/pkgs/build-support/setup-hooks/make-binary-wrapper/make-binary-wrapper.sh

I certainly hope not, especially since makeWrapper doesn't do the same thing. If you want wildcard expansion when either implementation of makeWrapper is called, you can leave the wildcards unquoted/unescaped and bash will expand them first.

Here's the result of a quick ripgrep:

```
$ rg -e '--a(ppen|d)d-flags.*\*'
pkgs/development/tools/schemacrawler/default.nix
26:      --add-flags "-cp $out/lib/*:$out/config" \

pkgs/development/tools/flyway/default.nix
19:      --add-flags "-classpath '$out/share/flyway/lib/*:$out/share/flyway/drivers/*'" \

pkgs/development/libraries/rabbitmq-java-client/default.nix
23:      --add-flags "-Djava.awt.headless=true -cp $out/share/java/\* com.rabbitmq.examples.PerfTest"

pkgs/tools/security/cryptomator/default.nix
43:      --add-flags "--class-path '$out/share/cryptomator/libs/*'" \

pkgs/applications/networking/instant-messengers/signal-cli/default.nix
23:      --add-flags "-classpath '$out/lib/*:${libmatthew_java}/lib/jni'" \

pkgs/applications/office/jameica/default.nix
64:      --add-flags "-cp $out/share/java/jameica.jar:$out/share/jameica-${version}/* ${
```

All of these files use makeWrapper or makeShellWrapper, not makeBinaryWrapper.
