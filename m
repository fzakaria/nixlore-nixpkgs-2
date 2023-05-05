From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add an "addPackages" utility to python buildEnv
Date: Fri, 05 May 2023 05:56:59 +0000
Message-ID: <97467.c1535736912@nixpkgs.nixlore.dev>
In-Reply-To: <97467@nixpkgs.nixlore.dev>
References: <97467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97467#issuecomment-1535736912
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I really think chained `.withPackages` calls should be additive and it's currently a bug that they are not. It's surprising behavior when `(python.withPackages f).withPackages g` only contains packages from `g`.

IMO the addition of a separate `addPackages` isn't the solution and we should just change `.withPackages`.

I was able to make it work using the override of `extraLibs` as suggested in https://github.com/NixOS/nixpkgs/pull/97467#issuecomment-689315186, but this isn't very ergonomic.
