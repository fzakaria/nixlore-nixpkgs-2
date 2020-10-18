From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica 12 does not start
Date: Sun, 18 Oct 2020 17:46:59 +0000
Message-ID: <100861.c711328812@nixpkgs.nixlore.dev>
In-Reply-To: <100861@nixpkgs.nixlore.dev>
References: <100861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100861#issuecomment-711328812
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I know what's happening here; #100056 didn't trigger a rebuild of the derivation. I assume anyone having this issue has a derivation in the nix store that is not up to date with the current packaging. You will have to remove Mathematica from your system (remove from your config, rebuild, and do a `# nix-collect-garbage -d`, etc) and reinstall. This fixed the issue for me.
