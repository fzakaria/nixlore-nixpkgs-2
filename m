From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: clean up the kernel building section a bit
Date: Wed, 21 Dec 2022 12:39:16 +0000
Message-ID: <178565.c1361263273@nixpkgs.nixlore.dev>
In-Reply-To: <178565@nixpkgs.nixlore.dev>
References: <178565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178565#issuecomment-1361263273
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Revived this in https://github.com/NixOS/nixpkgs/pull/207095, along with some other minor simplifications.

> which looks for me that overriding needs to be passed via `argsOverride` which then possibly has to be updated in the documentation.

Each kernel version calls `buildLinux` with `args // { src, modDirVersion, version } // args.argsOverride`, so you should only use `argsOverride` when you want to override one of the attributes in the middle. In general you shouldn't touch `src` or `modDirVersion` (which is tied to `src`, added a note about that in the manual). `version` can be overridden though, and that will only work with `argsOverride.version`. Maybe we should move `args` *after* the hardcoded attributes and just get rid of that `argsOverride` nonsense.
