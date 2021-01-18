From: "phile314" <phile314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slimserver fails to communicate with Spotify on Raspberry Pi 4
Date: Mon, 18 Jan 2021 11:01:51 +0000
Message-ID: <109270.c762172337@nixpkgs.nixlore.dev>
In-Reply-To: <109270@nixpkgs.nixlore.dev>
References: <109270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109270#issuecomment-762172337
X-GitHub-Login: phile314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know anything about the rust part, but I guess that could be problematic.

I see two options:
1. Add the spotty binary to the path of the systemd service (`systemd.services.slimserver.path`)
2. Add an extra-parameter to the slimserver package derivation to splice in extra binaries to the `wrapProgram` call

I think option 1 is cleaner. I think that way you can also keep spotty in your private branch or try to get it merged into nixpkgs proper, whichever you prefer.
