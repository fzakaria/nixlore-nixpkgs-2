From: "virusdave" <virusdave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabula: pin jre version
Date: Tue, 05 Sep 2023 13:16:27 +0000
Message-ID: <222581.c1706603912@nixpkgs.nixlore.dev>
In-Reply-To: <222581@nixpkgs.nixlore.dev>
References: <222581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222581#issuecomment-1706603912
X-GitHub-Login: virusdave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anything else needed for this to be merged?

Can we get this merged please?  There may be other problems with the package, but this PR solves at least one of them.
```
nix-repl> :l <nixpkgs>
Added 16551 variables.

nix-repl> :u tabula.override { jre = jre8; }
this derivation will be built:
  /nix/store/bqpw8wz24vr2lq7a310d07xry6vzvk9m-tabula-1.2.1.drv
this path will be fetched (83.49 MiB download, 203.32 MiB unpacked):
  /nix/store/5dvwcbqv4ih6px62kj8npv9rlf1a9gjw-zulu8.54.0.21-ca-jdk-8.0.292
copying path '/nix/store/5dvwcbqv4ih6px62kj8npv9rlf1a9gjw-zulu8.54.0.21-ca-jdk-8.0.292' from 'https://cache.nixos.org'...
building '/nix/store/bqpw8wz24vr2lq7a310d07xry6vzvk9m-tabula-1.2.1.drv'...
unpacking sources
unpacking source archive /nix/store/c6wds4a1vqbl7m5sw1pwqiv6ac0lsk93-source
source root is source
patching sources
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing
mkdir: created directory '/nix/store/s32lxka1vava7y12m1vljdzppar444hx-tabula-1.2.1'
mkdir: created directory '/nix/store/s32lxka1vava7y12m1vljdzppar444hx-tabula-1.2.1/share'
mkdir: created directory '/nix/store/s32lxka1vava7y12m1vljdzppar444hx-tabula-1.2.1/share/tabula'
'AUTHORS.txt' -> '/nix/store/s32lxka1vava7y12m1vljdzppar444hx-tabula-1.2.1/share/tabula/AUTHORS.txt'
'LICENSE.txt' -> '/nix/store/s32lxka1vava7y12m1vljdzppar444hx-tabula-1.2.1/share/tabula/LICENSE.txt'
'README.txt' -> '/nix/store/s32lxka1vava7y12m1vljdzppar444hx-tabula-1.2.1/share/tabula/README.txt'
'tabula.jar' -> '/nix/store/s32lxka1vava7y12m1vljdzppar444hx-tabula-1.2.1/share/tabula/tabula.jar'
post-installation fixup
strip is /nix/store/lx0plin5vr5p21iv9pkhhq1ify6gxgl3-cctools-binutils-darwin-949.0.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/s32lxka1vava7y12m1vljdzppar444hx-tabula-1.2.1/bin
patching script interpreter paths in /nix/store/s32lxka1vava7y12m1vljdzppar444hx-tabula-1.2.1

dave @ laptop [nix-shell:~] $ tabula
2023-09-05 08:58:01.714:INFO::main: Logging initialized @295ms
2023-09-05 08:58:01.720:INFO:oejr.Runner:main: Runner
2023-09-05 08:58:01.841:INFO:oejs.Server:main: jetty-9.2.9.v20150224
2023-09-05 08:58:05.985:WARN:oeja.AnnotationConfiguration:main: ServletContainerInitializers: detected. Class hierarchy: empty
INFO: jruby 9.1.15.0 (2.3.3) 2017-12-07 929fde8 OpenJDK 64-Bit Server VM 25.292-b10 on 1.8.0_292-b10 +jit [darwin-x86_64]
INFO: using a shared (threadsafe!) runtime
DATA_DIR = /Users/dave/Library/Application Support/Tabula
DOCUMENTS_BASEPATH = /Users/dave/Library/Application Support/Tabula/pdfs
ENABLE_DEBUG_METHODS = false
running under / as root URI
============================================================
http://127.0.0.1:8080
============================================================
should we open browser?
java.lang.Boolean.getBoolean('tabula.openBrowser'): false

======================================================
Server now listening at: http://127.0.0.1:8080

You may now open a web browser to the above URL.
When you're done using the Tabula interface, you may
return to this window and press "Control-C" to close it.
======================================================

2023-09-05 08:58:11.840:INFO:oejsh.ContextHandler:main: Started o.e.j.w.WebAppContext@2f410acf{/,file:/private/var/folders/vv/k0fb7yx10zs5whxtk78k_dmh0000gn/T/jetty-0.0.0.0-8080-tabula.jar-_-any-1717563567806910962.dir/webapp/,AVAILABLE}{file:/nix/store/s32lxka1vava7y12m1vljdzppar444hx-tabula-1.2.1/share/tabula/tabula.jar}
2023-09-05 08:58:11.841:WARN:oejsh.RequestLogHandler:main: !RequestLog
2023-09-05 08:58:11.866:INFO:oejs.ServerConnector:main: Started ServerConnector@6dcf7b6a{HTTP/1.1}{0.0.0.0:8080}
2023-09-05 08:58:11.867:INFO:oejs.Server:main: Started @10450ms
["_dontcare"]
Sep 05, 2023 8:58:58 AM org.apache.pdfbox.pdmodel.font.FileSystemFontProvider loadDiskCache
WARNING: New fonts found, font cache will be re-built
Sep 05, 2023 8:58:58 AM org.apache.pdfbox.pdmodel.font.FileSystemFontProvider <init>
WARNING: Building on-disk font cache, this may take a while
Sep 05, 2023 8:59:00 AM org.apache.pdfbox.pdmodel.font.FileSystemFontProvider <init>
WARNING: Finished building on-disk font cache, found 814 fonts
^C

dave @ laptop [nix-shell:~] $

```
...and then proceeded to successfully use the tool to extract tabular data from a PDF.
