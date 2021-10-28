From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r-modules: add GitHub only r packages
Date: Thu, 28 Oct 2021 08:41:32 +0000
Message-ID: <93883.c953634701@nixpkgs.nixlore.dev>
In-Reply-To: <93883@nixpkgs.nixlore.dev>
References: <93883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93883#issuecomment-953634701
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it'd be great to have some support for github based r packages, but I'm now not sure they should be part of rPackages. Is there any reason to have them part of the rPackages tree? I'm concerned about conflicts and how to resolve them. Specifically, it's not unusual to have a github hosted R package get listed in CRAN/BIOC, at which point there is a conflict to resolve as it will show up as part of the CRAN/BIOC package set automatic update.

Another option to consider is to just manually manage these github packages outside of the automatically generated rPackages tree, like any other package in nixpkgs. This would allow us to leverage tools like `nix-update` instead to keep these github packages up to date, rather than reimplementing the same functionality in generate-r-packages. It also would allow an opportunity to properly fill out the metadata (including importantly maintainers), something that is currently missing from the generated rPackages and that I'm keen on fixing.

One final though is that many use cases might be covered by an r2nix tool, or with a recursive nix expression that parses `DESCRIPTION`. We can't consider recursive nix as part of nixpkgs but it would allow the easy addition of arbitrary packages as part of an R environment.
