From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freshBootstrapTools: rename from stdenvBootstrapTools
Date: Wed, 20 Jul 2022 22:00:55 +0000
Message-ID: <182058.c1190805199@nixpkgs.nixlore.dev>
In-Reply-To: <182058@nixpkgs.nixlore.dev>
References: <182058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182058#issuecomment-1190805199
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After the change we can see both present in top level:

```
$ nix repl -f pkgs/top-level/release.nix
Welcome to Nix 2.10.3. Type :? for help.

Loading installable ''...
Added 16795 variables.
nix-repl> stdenvBootstrapTools
{ aarch64-linux = { ... }; i686-linux = { ... }; x86_64-darwin = { ... }; x86_64-linux = { ... }; }

nix-repl> freshBootstrapTools
{ }
```

Not sure why `freshBootstrapTools` is empty. Possible another bug.

UPDATE: possibly intended: all attrsets are scrubbed down to empty (including `pkgsCross`).
