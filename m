From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/generations-dir: Improve symlinking in `/boot`
Date: Thu, 05 Dec 2024 01:07:39 +0000
Message-ID: <198728.c2518870512@nixpkgs.nixlore.dev>
In-Reply-To: <198728@nixpkgs.nixlore.dev>
References: <198728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198728#issuecomment-2518870512
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is not how stateVersion is meant to be used.

`nixos/README.md` says:

> - Ensure that option changes are backward compatible.
> ...
>  - Use `lib.versionAtLeast config.system.stateVersion "24.05"` on backward incompatible changes which may corrupt, change or update the state stored on existing setups.

I get that "state" was meant for handling things like Postgres upgrades, but there are plenty of `stateVersion` checks in nixpkgs that are using it to change a default option value without breaking existing users.

Since this change could break boot, we shouldn't quietly change behavior on users. But the existing behavior is not a good default.

If not `stateVersion`, then what would you suggest?
