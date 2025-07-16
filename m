From: "mrdev023" <mrdev023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] ue5: init at 5.0.1
Date: Wed, 16 Jul 2025 11:11:17 +0000
Message-ID: <170443.c3078088282@nixpkgs.nixlore.dev>
In-Reply-To: <170443@nixpkgs.nixlore.dev>
References: <170443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170443#issuecomment-3078088282
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Sorry for the late, i was busy with another project. Someone know how cdn-deps.nix and nuget-deps.nix is generated ? What's the tool name ?
> 
> for nuget deps:
> 
> > When packaging a new application, you need to fetch its dependencies. Create an empty deps.nix, set nugetDeps = ./deps.nix, then run nix-build -A package.fetch-deps to generate a script that will build the lockfile for you.
> 
> in case of nixpkgs its `nix build .#packagename.fetch-deps`
> 
> it will drop a script you should run, provide a path to it like so:
> 
> `./result ./.../deps.nix`
> 
> you should use .json format instead for nuget deps if possible tho, nix format is deprecated the process is the same just use .json instead of nix
> 
> also make sure the empty file is staged in git, otherwise it wont work
> 
> if you cannot use that (might not work here as the deps are fetched manually instead of using buildDotnetModule), theres a manual method described in nixpkgs docs

Thx ^^
