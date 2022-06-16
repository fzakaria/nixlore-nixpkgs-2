From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-generate-config: Add nixpkgs.hostPlatform to hardware-configuration.nix
Date: Thu, 16 Jun 2022 21:06:16 +0000
Message-ID: <177672.c1158130836@nixpkgs.nixlore.dev>
In-Reply-To: <177672@nixpkgs.nixlore.dev>
References: <177672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177672#issuecomment-1158130836
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> 1. Shouldn't `localSystem` get deprecated too?

Kind of. It's bunched in with the other "legacy" options in the assertion the enforces the mutual exclusion of the old and new options.

> 2. Add a `lib.warn` to the deprecated items?

Not yet. The new options need to exist for some time to make it feasible for the ecosystem to start a migration. For now it's only a preview for flakes users and "typical" NixOS users. Deployment tools like NixOps and the numerous other ones can only switch when the new options are supported in all releases. Adding warnings will only upset people.

> 3. Add something to the release notes?

Ah yes, of course. Done.

-----

The manual does not need changes yet, because the old way is fully supported. Changes can be made if and when it is decided later that this becomes the blessed way.
