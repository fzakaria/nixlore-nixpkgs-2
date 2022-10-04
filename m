From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs: make `nixpkgs.config` mergeable
Date: Tue, 04 Oct 2022 13:29:54 +0000
Message-ID: <194207.c1267002199@nixpkgs.nixlore.dev>
In-Reply-To: <194207@nixpkgs.nixlore.dev>
References: <194207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194207#issuecomment-1267002199
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This kinda looks good, but I think we should address a deeper issue, which is the (worse) duplication of the same logic from Nixpkgs. I think we could give `nixpkgs.config` a submodule type and `imports` `pkgs/top-level/config.nix` in it. That way, `packageOverrides` like any other option can be represented by nothing more than module system types.
