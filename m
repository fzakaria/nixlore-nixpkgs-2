From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyqt4: 4.12 -> 4.12.3
Date: Wed, 01 Sep 2021 11:32:28 +0000
Message-ID: <123263.c910197511@nixpkgs.nixlore.dev>
In-Reply-To: <123263@nixpkgs.nixlore.dev>
References: <123263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123263#issuecomment-910197511
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 4.12.1 seems to be the last version that works. @eduardosm Is there any reason you need a version later than 4.12.1?

@L-as Not really, feel free to open a downgrade PR. It might be also a good idea to include `pythonImportsCheck`.

Looking at the diff between 4.12.1 and 4.12.2, I think it is caused by
```diff
-    argv = ['"' + sipcfg.sip_bin + '"', '-w']
+    argv = ['"' + sipcfg.sip_bin + '"', '-w', '-n', 'PyQt4.sip']
```
in `configure.py`.

I don't have a machine with nix right now, so I can't run tests.
