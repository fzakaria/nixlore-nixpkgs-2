From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mongodb: fix running initialScript without a set root password
Date: Sat, 24 Oct 2020 21:39:44 +0000
Message-ID: <99037.c716058842@nixpkgs.nixlore.dev>
In-Reply-To: <99037@nixpkgs.nixlore.dev>
References: <99037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99037#issuecomment-716058842
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is an obvious one which can't break anything so I would love it if somebody could look over it. https://docs.mongodb.com/manual/reference/program/mongo/#bin.mongo shows that ` --password <password>, -p <password>` only makes sense noninteractively with an argument and "Specifies a username with which to authenticate to a MongoDB database that **uses authentication**." specifies that the user argument only makes sense if authentication is used. https://github.com/NixOS/nixpkgs/blob/5161708ff571c3ec097b3c5b753f0c5c9eb1a8d0/nixos/modules/services/databases/mongodb.nix#L112 specifies that a password is required if authentication is enabled.
