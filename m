From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gollum: add options for user and group of gollum process
Date: Thu, 01 Dec 2022 16:28:59 +0000
Message-ID: <203621.c1334031711@nixpkgs.nixlore.dev>
In-Reply-To: <203621@nixpkgs.nixlore.dev>
References: <203621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203621#issuecomment-1334031711
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure why both changes would be necessary or what they would change.
> 
> But I am not that experience with them, either. So if you think it were better to change them, I will certainly do that

`DynamicUser` is a systemd feature that allocates a dynamic user and manage the UID/GIDs allocations for you, making the first change useless. 

The first change allocates a static UID/GID to prevent any clash, i.e. two services sharing the same UIDs/GIDs (due to recycling or whatever) which would let the other service access Gollum data.

I would advise to go for the first change and we may revisit it later through DynamicUser if possible at all.
