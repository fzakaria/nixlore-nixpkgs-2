From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Mon, 05 Sep 2022 01:44:53 +0000
Message-ID: <177578.c1236470822@nixpkgs.nixlore.dev>
In-Reply-To: <177578@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#issuecomment-1236470822
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, the core API hash incorporates the 3rd party libraries installed on the build machine, so we can't really reproduce it.  It seems the only way to eliminate the hash mismatch would be to build all the templates ourselves using the same dependencies as the editor.  Problem is, I'm not sure if it's even possible to build, say, standard linux export templates from a Nix derivation.  It may be that we just have to accept the hash mismatch.  The resulting game seems to run regardless.  ~~I'll look into whether it's possible to build all these templates from Nix, though...~~  Update: Looks like it's not practically viable.  It's technically possible with Nix, but not with the infrastructure of Nixpkgs.
