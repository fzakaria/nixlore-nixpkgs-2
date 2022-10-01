From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] RFC: nixos/release: Make aarch64-linux a supported system again
Date: Sat, 01 Oct 2022 18:21:01 +0000
Message-ID: <193600.c1264445164@nixpkgs.nixlore.dev>
In-Reply-To: <193600@nixpkgs.nixlore.dev>
References: <193600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193600#issuecomment-1264445164
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't be keen on creating so many jobs(ets), as the central Hydra element isn't very efficient there.  Caching a build from another jobset apparently needs nontrivial work, e.g. after `staging-next` merge it can take several hours to just do that for those roughly 240k jobs we have in the jobsets attached to the `master` branch.
