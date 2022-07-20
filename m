From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freshBootstrapTools: rename from stdenvBootstrapTools
Date: Wed, 20 Jul 2022 22:23:04 +0000
Message-ID: <182058.c1190820197@nixpkgs.nixlore.dev>
In-Reply-To: <182058@nixpkgs.nixlore.dev>
References: <182058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182058#issuecomment-1190820197
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like plain rename does not work anymore and fails eval. I wonder if 5643714dea562f0161529ab23058562afeff46d0 somehow relies on new meaning of stdenvBootstrapTools. I don't see how exacly how they are related. Maybe @alyssais knows?

I suspect things were broken for a while. Before this change:

```
# command from pkgs/os-specific/linux/busybox/default.nix:# nix build -f pkgs/top-level/release.nix stdenvBootstrapTools.x86_64-linux.dist
$ nix build -f pkgs/top-level/release.nix stdenvBootstrapTools.x86_64-linux.dist
error: attribute 'x86_64-linux' in selection path 'stdenvBootstrapTools.x86_64-linux.dist' not found
```

After the change:

```
$ nix build -f pkgs/top-level/release.nix stdenvBootstrapTools.x86_64-linux.dist
error: anonymous function at /home/slyfox/dev/git/nixpkgs-master/pkgs/stdenv/linux/make-bootstrap-tools.nix:1:1 called with unexpected argument 'localSystem'

       at /home/slyfox/dev/git/nixpkgs-master/pkgs/top-level/release.nix:169:16:

          168|             inherit
          169|               (import ../stdenv/linux/make-bootstrap-tools.nix {
             |                ^
          170|                 localSystem = { inherit system; };
```
