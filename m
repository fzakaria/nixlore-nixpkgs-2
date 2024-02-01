From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opensearch-cli cannot find java "in bundled sdk"
Date: Thu, 01 Feb 2024 05:55:47 +0000
Message-ID: <237057.c1920568216@nixpkgs.nixlore.dev>
In-Reply-To: <237057@nixpkgs.nixlore.dev>
References: <237057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237057#issuecomment-1920568216
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've installed `opensearch` and `opensearch-cli` but it seems they still don't really work. I'm guessing `opensearch` is calling `opensearch-keystore` which is calling `opensearch-cli` in the wrong location.

```

╭ zeph  ~/work/code/flakehub/experimental dev-env 10sec 175ms
╰🡒  opensearch
/nix/store/gi9ar6wrkdfv1y8qhd1jlmwpv9g0cpsh-opensearch-2.11.1/bin/opensearch-keystore: line 5: /nix/store/gi9ar6wrkdfv1y8qhd1jlmwpv9g0cpsh-opensearch-2.11.1/bin/open
search-cli: No such file or directory
Exception in thread "main" java.lang.RuntimeException: starting java failed with [1]
output:
[0.000s][error][logging] Error opening log file 'logs/gc.log': No such file or directory
[0.000s][error][logging] Initialization of output 'file=logs/gc.log' using options 'filecount=32,filesize=64m' failed.
error:
Invalid -Xlog option '-Xlog:gc*,gc+age=trace,safepoint:file=logs/gc.log:utctime,pid,tags:filecount=32,filesize=64m', see error log for details.
Error: Could not create the Java Virtual Machine.
Error: A fatal exception has occurred. Program will exit.
        at org.opensearch.tools.launchers.JvmErgonomics.flagsFinal(JvmErgonomics.java:125)
        at org.opensearch.tools.launchers.JvmErgonomics.finalJvmOptions(JvmErgonomics.java:87)
        at org.opensearch.tools.launchers.JvmErgonomics.choose(JvmErgonomics.java:70)
        at org.opensearch.tools.launchers.JvmOptionsParser.jvmOptions(JvmOptionsParser.java:150)
        at org.opensearch.tools.launchers.JvmOptionsParser.main(JvmOptionsParser.java:108)

╭ zeph  ~/work/code/flakehub/experimental dev-env 244ms ✘1
╰🡒  /nix/store/gi9ar6wrkdfv1y8qhd1jlmwpv9g0cpsh-opensearch-2.11.1/bin/opensearch-keystore
/nix/store/gi9ar6wrkdfv1y8qhd1jlmwpv9g0cpsh-opensearch-2.11.1/bin/opensearch-keystore: line 5: /nix/store/gi9ar6wrkdfv1y8qhd1jlmwpv9g0cpsh-opensearch-2.11.1/bin/open
search-cli: No such file or directory
```
