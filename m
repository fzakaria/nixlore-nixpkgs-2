From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gollum: add options for user and group of gollum process
Date: Thu, 01 Dec 2022 17:14:28 +0000
Message-ID: <203621.c1334093847@nixpkgs.nixlore.dev>
In-Reply-To: <203621@nixpkgs.nixlore.dev>
References: <203621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203621#issuecomment-1334093847
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That does not sound like the gollum service would have the same uid as me (the user). The whole point of this PR is to be able to give the gollum service the same uid/user than the user itself, so I can have the wiki folder in my home directy with me as the owner.

Hm, in that case, I don't think this PR is right. You are still creating a `gollum` account.

I suggest to have a `mkIf (cfg.user == "gollum")` and create conditionally the account if needed.
