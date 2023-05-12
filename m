From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs: make `nixpkgs.config` mergeable
Date: Fri, 12 May 2023 01:59:13 +0000
Message-ID: <194207.c1544995383@nixpkgs.nixlore.dev>
In-Reply-To: <194207@nixpkgs.nixlore.dev>
References: <194207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194207#issuecomment-1544995383
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could change the Nixpkgs entrypoint to allow multiple `config` objects. It is itself backed by the module system, so it can easily merge the definitions on NixOS' behalf. For simplicity we might even pass modules, although that seems like unnecessary power.
`type = deferredModule` would make that easy on the NixOS side.
If we want to stop short of full modules, we could have a fairly simple custom type that preserves all the definitions as a list. Type-changing `types`.
The only downside (I think) of these solutions is that they're not readable on the NixOS side, although arguably such code could just read from `pkgs.config` instead.
