From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: switch to slapd.d configuration with structured settings
Date: Mon, 03 Aug 2020 16:07:59 +0000
Message-ID: <94610.c668107339@nixpkgs.nixlore.dev>
In-Reply-To: <94610@nixpkgs.nixlore.dev>
References: <94610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94610#issuecomment-668107339
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've removed the static UIDs/GIDs as suggested in nixos/rfcs#52, I think this is backwards compatible.

`DynamicUser` should be possible with `ExecStart = !slapd ...` (we need root initially to open sockets) and continuing to rely on `slapd` to drop permissions. This would not be compatible with user-defined data directories, if people are OK with that I can work on implementing it.
