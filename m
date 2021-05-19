From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python tests executed on source instead of artifacts
Date: Wed, 19 May 2021 07:47:40 +0000
Message-ID: <123561.c843839487@nixpkgs.nixlore.dev>
In-Reply-To: <123561@nixpkgs.nixlore.dev>
References: <123561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123561#issuecomment-843839487
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this issue is one more reason for separating build and check phase into different derivations.

But for the meantime, how about a `prepareForTests` hook that reads a list `keepDirsForCheckPhase` and deletes all directories from the current directory which are not listed?
By default this list would include `./test ./tests`.
