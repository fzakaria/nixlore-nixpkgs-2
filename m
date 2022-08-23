From: "unhammer" <unhammer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cg3: init at version 1.3.7
Date: Tue, 23 Aug 2022 21:29:51 +0000
Message-ID: <188011.c1224906507@nixpkgs.nixlore.dev>
In-Reply-To: <188011@nixpkgs.nixlore.dev>
References: <188011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188011#issuecomment-1224906507
X-GitHub-Login: unhammer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the package includes unit tests or other post-compile checks, they should be run in "checkPhase".

I tried 

```
+  doCheck = true;
+  checkPhase = ''
+    perl $src/test/runall.pl
+  '';
+
```
but the tests write to files (for diffing) and I got a bunch of errors saying that writing wasn't allowed and that tests failed (but hey the main test script exited with 0 so altogether they passed). Is there a standard way to deal with checkPhase tests that write to files in the test directory?
