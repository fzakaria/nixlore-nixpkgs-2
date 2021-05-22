From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: fix creating ./result symlink for flakes
Date: Sat, 22 May 2021 11:43:34 +0000
Message-ID: <123720.r666175667@nixpkgs.nixlore.dev>
In-Reply-To: <123720@nixpkgs.nixlore.dev>
References: <123720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123720#pullrequestreview-666175667
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Sorry for being so nit-picky, but this doesn't work when the `targetHost` is not set but the build host is. You wil get a symlink to a non-existing path. (If `targetHost` is set to localhost, it is unset here: https://github.com/NixOS/nixpkgs/blob/b3d35aacf8aaf19433ef2146e6124fa5070d81d5/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L138)

So maybe also check `buildHost`? Otherwise you could copy the closure and then make the symlink. Not sure what the preferred behaviour should be in this case.
