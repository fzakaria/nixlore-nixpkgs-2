From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hepmc3: 3.2.0 -> 3.2.2
Date: Thu, 02 Jul 2020 19:26:31 +0000
Message-ID: <92078.c653182950@nixpkgs.nixlore.dev>
In-Reply-To: <92078@nixpkgs.nixlore.dev>
References: <92078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92078#issuecomment-653182950
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IIRC, ROOT links against the numpy library, so using it with any other numpy library could break. Python libraries in nixpkgs usually use `propagatedBuildInputs` for their dependency on numpy (or any other python library), but we are not changing those. Some other options include: removing numpy support or instantiating `pythonPackages.root`.

then we should probably use something like `passthru` to do this. As propagating `python.pkgs.numpy` will also introduce the python38 interpreter into the user's environment which is strange, if a user also wanted to use `python37`, but now has a `python38` on his/her path.

cc @FRidh
