From: "msfjarvis" <msfjarvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lscolors: 0.8.0 -> 0.8.1
Date: Tue, 16 Nov 2021 11:09:30 +0000
Message-ID: <145958.c970164916@nixpkgs.nixlore.dev>
In-Reply-To: <145958@nixpkgs.nixlore.dev>
References: <145958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145958#issuecomment-970164916
X-GitHub-Login: msfjarvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Disables tests since they now attempt to create and set permissions on temporary files: [sharkdp/lscolors@`c6e191b`/src/lib.rs#L577](https://github.com/sharkdp/lscolors/blob/c6e191b91f637058ba932a4f7b065f2e19d8a1ba/src/lib.rs#L577)
> 
> Can't we `export TMPDIR=$(mktemp -d)` or something similar? Then the tests should have write-access inside, right?

I tried implementing it like this but the tests still fail. Is there something here I'm doing wrong?

```diff
-  # Tests attempt to create and set permissions on files
-  doCheck = false;
+  checkPhase = ''
+    export TMPDIR="$(mktemp -d)"
+    cargoCheckHook
+  '';
```
