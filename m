From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.generators: add toTOML
Date: Wed, 10 Apr 2024 19:25:36 +0000
Message-ID: <243390.c2048284835@nixpkgs.nixlore.dev>
In-Reply-To: <243390@nixpkgs.nixlore.dev>
References: <243390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243390#issuecomment-2048284835
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lib.generators` return the generated config values as strings, which I'm pretty sure is _never_ strictly necessary. And that's the constraint that prevents it from using derivations underneath instead of implementing it in Nix. This constraint doesn't exist for `pkgs.formats` because it returns a path instead, so it's more flexible and can support more formats. In essence, `pkgs.formats` is always going to be a super-set of `lib.generators`.
