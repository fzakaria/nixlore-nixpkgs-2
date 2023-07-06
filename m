From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Thu, 06 Jul 2023 11:15:38 +0000
Message-ID: <177272.c1623492006@nixpkgs.nixlore.dev>
In-Reply-To: <177272@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#issuecomment-1623492006
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So about `top-level/config.nix`, I'm thinking about introducing an assertions system there, since it can do warnings already.

About `check-meta.nix`, IMHO the current situation of using `typeCheck metaTypes` is unsustainable. Either we use a full configuration system with `evalModules` for meta attributes, or if the performance hit would be too great we go back to a completely separate and manually written value check. Because having the type system without being able to use half of its features really feels like worst-of-both-worlds here.
