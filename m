From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] isabelle: Prebuild HOL session
Date: Wed, 19 Jan 2022 13:28:45 +0000
Message-ID: <154272.c1016466397@nixpkgs.nixlore.dev>
In-Reply-To: <154272@nixpkgs.nixlore.dev>
References: <154272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154272#issuecomment-1016466397
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During build, I get this error:
```
Exception in thread "Isabelle.thread-11" Exception in thread "Isabelle.thread-15" java.io.IOException: Cannot run program "/usr/bin/env": error=2, No such file or directory
        at java.base/java.lang.ProcessBuilder.start(ProcessBuilder.java:1143)
        at java.base/java.lang.ProcessBuilder.start(ProcessBuilder.java:1073)
        at isabelle.setup.Environment.exec_process(Environment.java:234)
        at isabelle.setup.Environment.kill_process(Environment.java:451)
        at isabelle.Bash$Process.signal(bash.scala:130)
        at isabelle.Bash$Process.$anonfun$terminate$1(bash.scala:144)
        at scala.runtime.java8.JFunction0$mcV$sp.apply(JFunction0$mcV$sp.scala:18)
        at isabelle.Isabelle_Thread.interrupt_handler(isabelle_thread.scala:188)
        at isabelle.Isabelle_Thread$.interrupt_handler(isabelle_thread.scala:116)
        at isabelle.Isabelle_Thread$.try_uninterruptible(isabelle_thread.scala:128)
        at isabelle.Bash$Process.terminate(bash.scala:143)
        at isabelle.Bash$Process.$anonfun$shutdown_hook$1(bash.scala:157)
        at isabelle.Isabelle_Thread.run(isabelle_thread.scala:141)
Caused by: java.io.IOException: error=2, No such file or directory
        at java.base/java.lang.ProcessImpl.forkAndExec(Native Method)
        at java.base/java.lang.ProcessImpl.<init>(ProcessImpl.java:314)
        at java.base/java.lang.ProcessImpl.start(ProcessImpl.java:244)
        at java.base/java.lang.ProcessBuilder.start(ProcessBuilder.java:1110)
        ... 12 more
java.io.IOException: Cannot run program "/usr/bin/env": error=2, No such file or directory
        at java.base/java.lang.ProcessBuilder.start(ProcessBuilder.java:1143)
        at java.base/java.lang.ProcessBuilder.start(ProcessBuilder.java:1073)
        at isabelle.setup.Environment.exec_process(Environment.java:234)
        at isabelle.setup.Environment.kill_process(Environment.java:451)
        at isabelle.Bash$Process.signal(bash.scala:130)
        at isabelle.Bash$Process.$anonfun$terminate$1(bash.scala:144)
        at scala.runtime.java8.JFunction0$mcV$sp.apply(JFunction0$mcV$sp.scala:18)
        at isabelle.Isabelle_Thread.interrupt_handler(isabelle_thread.scala:188)
        at isabelle.Isabelle_Thread$.interrupt_handler(isabelle_thread.scala:116)
        at isabelle.Isabelle_Thread$.try_uninterruptible(isabelle_thread.scala:128)
        at isabelle.Bash$Process.terminate(bash.scala:143)
        at isabelle.Bash$Process.$anonfun$shutdown_hook$1(bash.scala:157)
        at isabelle.Isabelle_Thread.run(isabelle_thread.scala:141)
Caused by: java.io.IOException: error=2, No such file or directory
        at java.base/java.lang.ProcessImpl.forkAndExec(Native Method)
        at java.base/java.lang.ProcessImpl.<init>(ProcessImpl.java:314)
        at java.base/java.lang.ProcessImpl.start(ProcessImpl.java:244)
        at java.base/java.lang.ProcessBuilder.start(ProcessBuilder.java:1110)
        ... 12 more
```
The build continues though, and the prebuilt HOL session seems to work fine.  IIRC a long time ago we prebuilt the HOL session, but I've disabled it in 2016 because it didn't seem to work (the HOL session was still getting built on first startup).  It's great to see this working again!
