From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Tube archivist
Date: Wed, 27 Aug 2025 19:22:23 +0000
Message-ID: <248397.c3229473017@nixpkgs.nixlore.dev>
In-Reply-To: <248397@nixpkgs.nixlore.dev>
References: <248397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248397#issuecomment-3229473017
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think a patch is a decent option. We need to patch the source anyways to move the `staticfiles` path outside the source directory, which it sounds like I'd have a hard time upstreaming.

Unfortunately I also realized that Elasticsearch 8.x is required, which has been blocked from Nixpkgs for over a year (#324787). If someone else gets that merged then I'll create the PR for the Tube Archivist package + module.

Also, the issue with secrets isn't how to get them into Tube Archivist. The difficulty is configuring Elasticsearch to have a user + password, which is done in the Dockerfile but is hard to convert into a systemd unit since a NixOS elasticsearch instance could be used for other (non-tubearchivist) applications.
