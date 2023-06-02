From: "AliasQli" <AliasQli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] jetbrains: add plugin support
Date: Fri, 02 Jun 2023 08:04:57 +0000
Message-ID: <223593.c1573324752@nixpkgs.nixlore.dev>
In-Reply-To: <223593@nixpkgs.nixlore.dev>
References: <223593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223593#issuecomment-1573324752
X-GitHub-Login: AliasQli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, I want a quick fix, so I currently uses a dirty hack

And while I tried to copy and use your code directly I encountered a strange error which I think you may know something about:

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/...
do not know how to unpack source archive /nix/store/...
```

This happened when I was trying to install the copilot plugin, and it's a zip file. I also tried to unpack it manually, and my file explorer failed but `unzip` succeeded, so I figured there's some oddity with this zip file. In the end I used `fetchurl` instead and `unzip` to unpack it manually in `unpackPhase`.
