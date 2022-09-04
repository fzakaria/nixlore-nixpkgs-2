From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia-bin: 1.7.3 -> 1.8.0
Date: Sun, 04 Sep 2022 01:29:08 +0000
Message-ID: <189656.c1236228852@nixpkgs.nixlore.dev>
In-Reply-To: <189656@nixpkgs.nixlore.dev>
References: <189656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189656#issuecomment-1236228852
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sat 03 Sep 2022, ofborg[bot] wrote:
> 
> @ofborg[bot] requested your review on: NixOS/nixpkgs#189656 julia-bin: 1.7.3 -&gt; 1.8.0.

Looks like a great start wentasah!

Quick comments:

1. Deprecate 1.7.x in `aliases.nix`, it is no longer supported upstream
2. Remove `patches` and the symlink hack for patches in the expression, there is no need to have a placeholders
3. You can rename `1.7-bin.nix` to `1.8-bin.nix` and delete `patches/1.7-bin`

In terms of the certificates, I would have to read the Julia code and think about it more deeply than I have time for right now. It does *sound* serious though.
