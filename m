From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-bootstrap-tools-cross: fix typo which prevents hydra eval
Date: Fri, 25 Mar 2022 03:41:17 +0000
Message-ID: <165733.c1078623067@nixpkgs.nixlore.dev>
In-Reply-To: <165733@nixpkgs.nixlore.dev>
References: <165733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165733#issuecomment-1078623067
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314, please take a look at this when you get a chance.  You are familiar with the background here.

Also, can anybody explain to me how to reproduce exactly what expression Hydra is evaluating [here](https://hydra.nixos.org/eval/1750828?filter=mips&compare=1750620&full=#tabs-inputs)?  It isn't simply

```
nix-build pkgs/top-level/release-cross.nix
```

since that evaluates to an attrset, not a derivation (so the command above does nothing).  Clearly there is much more "input" to this job than is shown on the webpage; at minimum you need

```
nix-build pkgs/top-level/release-cross.nix -A bootstrapTools.mips64el-linux-gnuabi64
```

plus you need to pass a value for `supportedSystems` to avoid the `abort` on line 212.  Where is Hydra getting these values from?
