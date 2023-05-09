From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildDotnetModule` with `ReadyToRun` restricts the derivation to a single platform
Date: Tue, 09 May 2023 10:11:02 +0000
Message-ID: <230848.c1539853924@nixpkgs.nixlore.dev>
In-Reply-To: <230848@nixpkgs.nixlore.dev>
References: <230848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230848#issuecomment-1539853924
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also ran into problems related to Ready2Run, however for me they were related to binaries embedded in nuggets that could run in nix (related: https://github.com/NixOS/nixpkgs/issues/181373)

Can you elaborate on the problem with crossgen2 packages coexisting? It should not be a problem for multiple crossgen nuggets to be available, dotnet should choose the correct one automatically during build. All crossgen packages should also be included in the generated deps, since dotnet restore is run for every runtime specified during fetch-deps execution
