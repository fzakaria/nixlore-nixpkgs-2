From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixVersions.stable: 2.15 -> 2.17
Date: Wed, 16 Aug 2023 23:03:17 +0000
Message-ID: <247475.c1681377373@nixpkgs.nixlore.dev>
In-Reply-To: <247475@nixpkgs.nixlore.dev>
References: <247475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247475#issuecomment-1681377373
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius I think you're mostly right, but IMO your argument is backwards.

I think Nix needs an integration test gating releases that checks what happens when the release is used in nixpkgs, and what the broad impact will be.

The current cycle of:
1. Nix releases `2.x`
2. We import it into `nixpkgs`
3. A bunch of things break, we report and fix them upstream (i.e. in Nix)
4. Nix releases `2.(x+1)` with the fixes
5. We import it into `nixpkgs`
6. There were other things in the release, which break a bunch of things
7. ...

Is not really sustainable.
