From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: 2.13.3 -> 2.15.1
Date: Thu, 01 Jun 2023 18:32:58 +0000
Message-ID: <233439.c1572583554@nixpkgs.nixlore.dev>
In-Reply-To: <233439@nixpkgs.nixlore.dev>
References: <233439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233439#issuecomment-1572583554
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point, I don't think there's any policy for that but I guess something like this would make sense:

> Upon new minor Nix releases, `nixVersions.unstable` should be updated to the new release. If no major breaking changes were reported with the previous `nixVersions.unstable` release, `nixVersions.stable` may be set to the previous `nixVersions.unstable`.

Therefore `stable` is always lagging behind `unstable` by at least one minor release.

Normally we shouldn't require this for packages, but Nix's poor track-record of making breaking changes and its importance should make us consider this.

Since we already got confirmation by the Nix team that 2.15 is looking good, I'll make `stable` point to `2.15` here.
