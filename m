From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: misc fixes
Date: Sat, 24 Jun 2023 18:10:59 +0000
Message-ID: <239622.c1605674411@nixpkgs.nixlore.dev>
In-Reply-To: <239622@nixpkgs.nixlore.dev>
References: <239622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239622#issuecomment-1605674411
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mdarocha I see you added pkgs/development/compilers/roslyn/extended-deps.nix, but it appears to be unnecessary now. Could it have something to do with which platform fetch-deps is run on? Maybe I'll try to bisect it...

It was added that way since SDK references (ie. `<Project Sdk="some-nuget" />`) were restored during build time implicitly, and I could force it to be restored during `dotnet restore`. If it's now properly picked up in `deps.nix`, my guess is that some dotnet update changed that behaviour to properly restore those SDK references. Maybe looking into PRs merged to dotnet repos will give an answer?
