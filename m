From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netbird-server: init module
Date: Tue, 24 Sep 2024 14:12:44 +0000
Message-ID: <247118.c2371424004@nixpkgs.nixlore.dev>
In-Reply-To: <247118@nixpkgs.nixlore.dev>
References: <247118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247118#issuecomment-2371424004
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Tom-Hubrecht I'm currently using this module and I'm curious why a Coturn submodule was added when a [Coturn module already existed](https://github.com/NixOS/nixpkgs/commits/master/nixos/modules/services/networking/coturn.nix) in NixOS? If I'm already using the other one should I point to that instead or should I run an instance from each module?

Because the current module does not allow specifying secrets so I had to create an overlay, under the hood it uses `services.coturn` so the options should merge
