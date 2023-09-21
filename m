From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert the sudo-rs change: #256294, #253876
Date: Thu, 21 Sep 2023 18:43:52 +0000
Message-ID: <256472.c1730115593@nixpkgs.nixlore.dev>
In-Reply-To: <256472@nixpkgs.nixlore.dev>
References: <256472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256472#issuecomment-1730115593
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > FWIW, a grep for `package.pname` in `nixos/` confirms what I thought: this is basically an unprecedented pattern, with the exception of two assertions for `searx` vs. `searxng` (which are direct forks of each other), and one assertion for `nginxQuic`. Nothing that does conditional configuration logic based on `pname` really currently exists other than what was implemented in this PR.
> 
> There is another one: locate, plocate and mlocate.

Indeed, thanks! I think this might be the only other one: looking for `hasPrefix.*\.name` also finds `mxisd` but the diff there is just finding a different executable name in the bin dir (which could be replaced by `mainProgram`, presumably) and some cosmetic filenames.

Unless people found a creative 3rd way to select based on package name 👀
