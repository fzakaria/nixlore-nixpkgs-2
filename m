From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastly: specify go OS and arch explicitly
Date: Tue, 26 Jul 2022 15:03:21 +0000
Message-ID: <182979.r1051149511@nixpkgs.nixlore.dev>
In-Reply-To: <182979@nixpkgs.nixlore.dev>
References: <182979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182979#pullrequestreview-1051149511
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

while we can't work out which go buildGoModule is using via nix can you add a comment in all-packages something like:

`// if overriding buildGoModule also pass in a matching version of go`

or we could check in bash to enforce it

`readlink -f $(which go)` == `${go}`

or both :shrug:
