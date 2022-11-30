From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Wed, 30 Nov 2022 01:29:27 +0000
Message-ID: <201859.c1331530508@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1331530508
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also nodePackages is not fully evaluated and node2nix uses python2 in generated files.

No, `nodejs-14_x.python` refers to `python3` and so do the others. This is from `node-env.nix`:
```
python = if nodejs ? python then nodejs.python else python2;
```
