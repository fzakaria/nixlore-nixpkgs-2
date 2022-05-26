From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bpftrace: Avoid manual page conflicts with bcc
Date: Thu, 26 May 2022 02:19:34 +0000
Message-ID: <174654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174654
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bpftrace ships bpftrace(8) alone and bcc ships a bunch of other tools,
but both packages ship manual pages for bcc tools.

Zap all manuals execept bpftrace.8 from bpftrace to avoid conflict spam:
```
building '/nix/store/jspx13hyfi2m9vlnbj5iywk6rxpxp7y0-system-path.drv'...
warning: collision between `/nix/store/dv7x07rmd2m7596f38kl9d5bnv545qz7-bpftrace-0.14.1-man/share/man/man8/biolatency.8.gz' and `/nix/store/lw1kw7077wk3j6cnvjrm904rs2w7785p-bcc-0.24.0/share/man/man8/biolatency.8.gz'
[... 28 more duplicate manuals ...]
```

@ragge @mic92 @thoughtpolice @martinetd @rvl

---
GitHub: https://github.com/NixOS/nixpkgs/pull/174654
base-commit: cb2c4f77aff60c30d0f4ecc37f1d49642882099f
