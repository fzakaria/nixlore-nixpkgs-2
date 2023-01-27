From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: systemdSupport: use lib.meta.availableOn
Date: Fri, 27 Jan 2023 08:42:47 +0000
Message-ID: <192197.c1406185236@nixpkgs.nixlore.dev>
In-Reply-To: <192197@nixpkgs.nixlore.dev>
References: <192197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192197#issuecomment-1406185236
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-env` does not support predicates and assumes plain strings. As a result `nixpkgs-review` complains at every review as `has invalid meta attribute 'badPlatforms'`:

```
$ nix-env --option system x86_64-linux -f /home/slyfox/.cache/nixpkgs-review/pr-212919/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
derivation 'systemd-252.4' has invalid meta attribute 'badPlatforms'
derivation 'systemd-minimal-252.4' has invalid meta attribute 'badPlatforms'
derivation 'systemd-stage-1-252.4' has invalid meta attribute 'badPlatforms'
derivation 'systemd-stage-1-network-252.4' has invalid meta attribute 'badPlatforms'
```

I'm surprised to see `meta` attributes not being plain values. It's not metadata if you need to evaluate it.
