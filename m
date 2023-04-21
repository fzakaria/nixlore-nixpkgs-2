From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update-luarocks-packages script broken
Date: Fri, 21 Apr 2023 22:17:14 +0000
Message-ID: <227475.c1518385612@nixpkgs.nixlore.dev>
In-Reply-To: <227475@nixpkgs.nixlore.dev>
References: <227475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227475#issuecomment-1518385612
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

indeed, I  introduced the bug recently. Here is a fix https://github.com/NixOS/nixpkgs/pull/227513 . The script still fails because lua-iconv fails (a known issue I am looking forward to see solved).
The updater runs https://github.com/nix-community/luarocks-nix on the packages listed in the csv file.
`luarocks nix lua-iconv --verbose` shows that the rockspec mentions a bad url https://luarocks.org/modules/luarocks/lua-iconv/7-3 . 
You can work around it by commenting the lua-iconv line in the maintainers/scripts/luarocks-packages.csv , maybe downgrade lua-iconv or propose a fix for it upstream.

Out of curiosity what lua packages are you interested in adding to nixpkgs ?
