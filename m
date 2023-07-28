From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't set multiple targets with Btrbk
Date: Fri, 28 Jul 2023 15:26:24 +0000
Message-ID: <241662.c1655884615@nixpkgs.nixlore.dev>
In-Reply-To: <241662@nixpkgs.nixlore.dev>
References: <241662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241662#issuecomment-1655884615
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`target` is a subsection which can contain further suboptions. It accepts attrset already. You should be able to write `target."ssh:/target/path" = { /* sub options */ };` like in tests.

https://github.com/NixOS/nixpkgs/blob/c8e9615acd48e3523bc62fe7ad55176c23fb1a62/nixos/tests/btrbk-section-order.nix#L14-L28

Alternatively, if you want to have different backup period for each target, you can write multiple `services.btrbk.instances` for the same volume.
