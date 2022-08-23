From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] gomod2nix: init at 1.3.0
Date: Tue, 23 Aug 2022 21:38:07 +0000
Message-ID: <188035.r1082791186@nixpkgs.nixlore.dev>
In-Reply-To: <188035@nixpkgs.nixlore.dev>
References: <188035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188035#pullrequestreview-1082791186
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this we would have the 4th way to package go programs. I assume vgo2nix would now be completely deprecated and should no longer be used. buildGoPackage is only used for programs that are not (yet) using go mod.

But what would be recommend for projects using go.mod? From an end user perspective buildGoModule does not require to generate a lock file and is well tested. gomod2nix on the other side requires you to run an extra tool to generate a lock file, is not well tested (yet), has more potential for bugs by parsing and fully understanding go.mod and has the overhead of more derivations.

I am not really convinced because I fail to see the advantaged for end users which do not value the idealistic advantages of gomod2nix.
