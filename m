From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: init 7.0
Date: Fri, 19 Aug 2022 05:14:30 +0000
Message-ID: <187133.c1220261026@nixpkgs.nixlore.dev>
In-Reply-To: <187133@nixpkgs.nixlore.dev>
References: <187133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187133#issuecomment-1220261026
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Itd be nice if we could only propagate SDK deps if a project actually requests them, although im not sure thats possible without IFD.

Thats possible without IFD, if we refactor it a bit. We can change `nuget-to-nix` generation to instead of excluding the sdk packages, it includes them with name only. Then, during restore if we encounter such a package, we pull its version and hash from the sdk deps.

That way, only the person that runs the update script downloads all the defined sdk packages, and when building another package, only the required deps are pulled into the store.
