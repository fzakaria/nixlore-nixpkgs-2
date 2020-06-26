From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos-generate-config: add Rust stub with tests
Date: Fri, 26 Jun 2020 11:08:35 +0000
Message-ID: <91353.c650122891@nixpkgs.nixlore.dev>
In-Reply-To: <91353@nixpkgs.nixlore.dev>
References: <91353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91353#issuecomment-650122891
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inspired by crate2nix from @kolloch, I added https://tera.netlify.app/docs as a template engine.
The reasoning behind this was to not having to manually concatenate configuration snippets and to get automatic escaping and an easy way of indenting nix expressions correctly. Its dependencies seems sane and does not go common standard ones. The release binary size is now 2.7mb with the templates compiled in. If that is too big the alternative would be to write by concatenation strings again (likely less readable). However if we plan to also rewrite other tools in nix with that and put in the same binary that might be bearable due to code sharing of crates.
