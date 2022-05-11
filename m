From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeBinaryWrapper: Variable expansion at runtime
Date: Wed, 11 May 2022 21:31:20 +0000
Message-ID: <172583.c1124313650@nixpkgs.nixlore.dev>
In-Reply-To: <172583@nixpkgs.nixlore.dev>
References: <172583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172583#issuecomment-1124313650
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does, see the man page. Probably just calls `system(3)` under the hood. Having to choose between that and build-time error detection is a tough call.

Found a derivation using this:
https://github.com/NixOS/nixpkgs/blob/cdb8f017e7e4ca155646b87bd56dc5a57dec0fd4/pkgs/applications/virtualization/docker-slim/default.nix#L35
