From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add updater script for `xorg.*` packages
Date: Fri, 27 Oct 2023 03:27:14 +0000
Message-ID: <207978.c1782231870@nixpkgs.nixlore.dev>
In-Reply-To: <207978@nixpkgs.nixlore.dev>
References: <207978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207978#issuecomment-1782231870
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah it works for me with some changes. Doesn't look like there are any updates apart from xorg-server :)

> Still has to be modified to work with individual packages

Right. I think the simplest thing to do for now would be to add this script alongside `generate-expr-from-tarballs.pl` so atleast there'd be a way in-tree to check for updates without having to manually go through `tarballs.list`. @NickCao what do you think?

Next step could be to add support for individual packages, although `generate-expr-from-tarballs.pl` will still need to run for all. We can wait to see if #262669 gets merged. 

EDIT: On second thought, the python script could directly update the url and hash in `default.nix` for individual packages without needing to regenerate the entire file. I can take a stab at it sometime next month unless someone gets to it first.
