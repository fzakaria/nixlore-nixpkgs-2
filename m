From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sd-image: Add option to control sd image expansion on boot.
Date: Sat, 16 Apr 2022 19:00:34 +0000
Message-ID: <91955.c1100734711@nixpkgs.nixlore.dev>
In-Reply-To: <91955@nixpkgs.nixlore.dev>
References: <91955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91955#issuecomment-1100734711
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry I missed this, but the `postBootCommands` here are not exclusively about expanding the partition.

The latter half, with `nix-store --load-db` will "rehydrate" the "dehydrated" store-only system on first boot if needed, when the `nix-path-registration` flag file is present.

Turning `expandOnBoot` to false *will break rehydration of the system* on first boot.
