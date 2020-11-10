From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postgresql: add debug versions
Date: Tue, 10 Nov 2020 11:54:08 +0000
Message-ID: <103287.c724654627@nixpkgs.nixlore.dev>
In-Reply-To: <103287@nixpkgs.nixlore.dev>
References: <103287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103287#issuecomment-724654627
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien Thanks for the tip, this way seems to make a lot more sense.

Here is what I did.
- cd in the nixpkgs forked repository
- then run `nix-build ./ -A postgresql_13`
- run `du -hs ./result/` and check the size. (about 20 mb for each version)

I tried not adding `separateDebugInfo = true;` and it didn't seem to make a difference.

I feel there is something about building packages locally that I don't understand.

I also tried inspecting the built derivation, but couldn't find the debugPath
`nix show-derivation /nix/store/d7bhq0dnhdi69rsskiizbplh306ysahy-postgresql-13.0.drv | jq '.[]|.outputs.debug.path'`
did not show anything
