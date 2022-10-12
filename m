From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: btrbk: settings option (in NixOS module) mishandles non-volume sections
Date: Wed, 12 Oct 2022 16:06:14 +0000
Message-ID: <195660.c1276416472@nixpkgs.nixlore.dev>
In-Reply-To: <195660@nixpkgs.nixlore.dev>
References: <195660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195660#issuecomment-1276416472
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/backup/btrbk.nix#L34-L38 there is sorting in place so the order is deterministic: for each nesting level, key value pairs go first and nested attributes go last. this makes the nix -> btrbk mapping deterministic and conforming to the note you linked: global values go first.
