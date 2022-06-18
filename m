From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Repeated use of `moduleType` or `(extendModules foo).type` in `attrsOf` can not use the `name` parameter.
Date: Sat, 18 Jun 2022 08:16:26 +0000
Message-ID: <177564.c1159394649@nixpkgs.nixlore.dev>
In-Reply-To: <177564@nixpkgs.nixlore.dev>
References: <177564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177564#issuecomment-1159394649
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround: add a submodule between `attrsOf` and `moduleType` so that the submodule can set the appropriate option in `moduleType`, instead of having `moduleType` itself rely on `_module.args.name` (which still can't be used, but doesn't have to be used).

Example: https://github.com/NixOS/nixpkgs/pull/176557/commits/7071f1d3a8f9c7233002747cac525d0f77e827b7
