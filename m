From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: Add `system.build.`{`toplevel`,`installBootLoader`}, improve error message
Date: Thu, 17 Mar 2022 01:55:44 +0000
Message-ID: <156503.c1069826598@nixpkgs.nixlore.dev>
In-Reply-To: <156503@nixpkgs.nixlore.dev>
References: <156503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156503#issuecomment-1069826598
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously it was only possible to override an attr in `system.build` using `mkAfter`:
```
system.build = mkAfter {
  attr = ...;
};
```

This now fails with `lib/types.nix:569:38 called with unexpected argument 'priority'`. The correct way is now to use `mkForce` like any other option.

I don't think this breakage needs to be fixed, since the new config is definitely better than the old `mkAfter` hack. I'm just posting this to help anyone else who runs into this cryptic error message.
