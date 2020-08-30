From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-install: add support for flakes
Date: Sun, 30 Aug 2020 20:33:37 +0000
Message-ID: <95194.c683467349@nixpkgs.nixlore.dev>
In-Reply-To: <95194@nixpkgs.nixlore.dev>
References: <95194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95194#issuecomment-683467349
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @worldofpeace are you sure? my installer iso built from unstable does not have it by default, and I only see it scoped to `nixos-rebuild` in `tools.nix`

Ooh, I thought you meant for the wrapped PATH for `nixos-install`, but actually you mean as a utility available in nixos by default. I think that's excessive, and we certainly wouldn't want to undo the wrapping for the tools as that would make them non-hermetic. So I would consider adding `jq` out of scope for this particular change as `jq` isn't really a necessary utility outside of these programs that need them.
