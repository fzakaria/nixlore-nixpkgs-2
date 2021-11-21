From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Move systemd-lib.nix and systemd-unit-options.nix into utils
Date: Sun, 21 Nov 2021 16:26:31 +0000
Message-ID: <146815.c974849168@nixpkgs.nixlore.dev>
In-Reply-To: <146815@nixpkgs.nixlore.dev>
References: <146815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146815#issuecomment-974849168
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A lot of this could be refactored into modules. We have some underappreciated possibilities in the module system could be quite helpful for keeping things together.
 - Submodules can import modules.
 - Options with `internal = true` can be used to perform computation in submodules rather than outside of them.
   For example the derivation that writes a unit can be a module. Similarly, the derivation that writes an entire systemd configuration (many units) can be a module.

This way, you won't need "utils" files as much.
