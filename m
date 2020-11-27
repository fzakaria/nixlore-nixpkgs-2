From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli: 1.18.150 -> 1.18.185
Date: Fri, 27 Nov 2020 03:19:23 +0000
Message-ID: <104816.c734624893@nixpkgs.nixlore.dev>
In-Reply-To: <104816@nixpkgs.nixlore.dev>
References: <104816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104816#issuecomment-734624893
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems that a quite a few other packages depend on it, and I'm moving _backwards_ by a patch number, so I thought it was probably wise to do it only for this specific package. Using a newer version won't fit the requirements for the `awscli` tool.

I'd be tempted to patch the `setup.py` in `patchPhase` to be less strict about the version of colorama that's in use rather than packaging a separate point release. It's not at all clear that awscli actually needs specifically 0.4.3, and it's easier on us if we don't have multiple disparate versions of packages floating around.
