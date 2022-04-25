From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packages from `nodePackages_latest` don't result in executables in $PATH.
Date: Mon, 25 Apr 2022 13:09:41 +0000
Message-ID: <145432.c1108550871@nixpkgs.nixlore.dev>
In-Reply-To: <145432@nixpkgs.nixlore.dev>
References: <145432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145432#issuecomment-1108550871
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai I suspect your test on 1.9.0 was tainted by the fact that 1.9.0 did not support `--nodejs-16` (svanderburg/node2nix@e73c616408b753c386301e1d21ac634c959a4b6f), and you didn’t notice because 1.9.0 also did not complain about invalid options (svanderburg/node2nix#272). If you account for this ([`--pkg-name nodejs-16_x`](https://github.com/svanderburg/node2nix/issues/236#issuecomment-947465067)), you’ll see that 1.9.0 is equally affected, matching the OP’s problem.
