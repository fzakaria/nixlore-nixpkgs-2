From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workbench: init at 43.3
Date: Sat, 11 Feb 2023 11:36:09 +0000
Message-ID: <208866.c1426705752@nixpkgs.nixlore.dev>
In-Reply-To: <208866@nixpkgs.nixlore.dev>
References: <208866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208866#issuecomment-1426705752
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added the patch by @hqurve from the upstream PR

```
  patches = [
    # Do not copy files with source permissions into home directory while
    # running Workbench, see https://github.com/sonnyp/Workbench/pull/188
    (fetchpatch {
      url = "https://github.com/sonnyp/Workbench/commit/c553f932c952057674c3333e4af84044153b76d7.patch";
      hash = "sha256-pFj2LvqJE7uGhCYs6GL2a7tj4n2BBoKcPzD1K1JZ3Rs=";
      name = "do-not-copy-source-perms.patch";
    })
  ];
``` 

But somehow I get

```
       last 10 log lines:
       > Perhaps you used the wrong -p or --strip option?
       > The text leading up to this was:
       > --------------------------
       > |--- src/langs/vala/vala.js
       > |+++ src/langs/vala/vala.js
       > --------------------------
       > File to patch:
       > Skip this patch? [y]
       > Skipping patch.
       > 1 out of 1 hunk ignored
       For full logs, run 'nix log /nix/store/jxk6ncv5r5i08a8n3r9199d8qdr34na9-workbench-43.3.drv'.
```

Patch was applied to the correct and latest version of Workbench :/
