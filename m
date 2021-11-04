From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nix: 2.3.16 -> 2.4
Date: Thu, 04 Nov 2021 15:10:38 +0000
Message-ID: <144197.c961138487@nixpkgs.nixlore.dev>
In-Reply-To: <144197@nixpkgs.nixlore.dev>
References: <144197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144197#issuecomment-961138487
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looked at this for a bit without knowing too much about what's going, and we got to `pkgs/top-level/nixpkgs-basic-release-checks.nix` running a `nix-env -qa` on a store paths that contains the current nixpkgs checkout. earlier in the script it initializes a new empty store that, according to the nix db, *does not contain* the store path it's being asked to work with. since that store path goes into `filterSource` it looks like we're getting caught in some newly added input validation.
