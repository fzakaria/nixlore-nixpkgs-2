From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lib.showOption` doesn't quote attributes with periods
Date: Thu, 30 Dec 2021 08:13:52 +0000
Message-ID: <152649.c1002918954@nixpkgs.nixlore.dev>
In-Reply-To: <152649@nixpkgs.nixlore.dev>
References: <152649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152649#issuecomment-1002918954
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that my suggested regex takes advantage of the fact that `builtins.match` doesn't seem to be unicode-aware, in that `builtins.match "[^[:punct:]]+" "«"` succeeds. This seems like a bug, so if Nix ever gains unicode support here, this might have to be modified to explicitly allow either common placeholder chars or just all non-ASCII chars.
