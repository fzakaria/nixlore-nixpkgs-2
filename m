From: "przemek-pokrywka" <przemek-pokrywka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't use slack on Ubuntu
Date: Sat, 15 Jul 2023 20:09:03 +0000
Message-ID: <215472.c1636876130@nixpkgs.nixlore.dev>
In-Reply-To: <215472@nixpkgs.nixlore.dev>
References: <215472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215472#issuecomment-1636876130
X-GitHub-Login: przemek-pokrywka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would recommend to double check if the problem is really about the package defined in nixpkgs or is it an issue with nix-env.
The reason: in the slack package I've installed, both the .desktop file and the icon were present, only the `XDG_DATA_DIRS` variable was not properly updated by the nix tooling (I'm using flox) - the variable was okay for the bash session, but was not set in the `.profile` so each time Gnome started, it was not picking it up.
