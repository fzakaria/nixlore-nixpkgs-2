From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Fri, 30 Jun 2023 23:27:03 +0000
Message-ID: <177578.c1615273242@nixpkgs.nixlore.dev>
In-Reply-To: <177578@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#issuecomment-1615273242
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LoveIsGrief I see that you recently wrote a change to the godot 3 derivation to distinguish it from godot 4.  I merged your change in to mine, but now I'm reconsidering how this should be done.

You renamed the binary to `godot3`, while naming the godot 4 binary to `godot4`, but you did not rename the other binaries accordingly, specifically `godot-export-templates`, `godot-headless`, and `godot-server`.  I think they should have a consistent naming.  You also left the `pname` in both derivations as "godot", but I think the binary name should be consistent with the pname of the derivation.

I think the question is:  Are the Godot 3 derivations ultimately going to go away and be replaced by Godot 4, or are they going to indefinitely co-exist?

- If the former, then Godot 3 should remain called "godot", while Godot 4 should be distinct from it and called "godot4", until eventually the Godot 4 derivation replaces it and takes on the name "godot".
- If the latter, then I think we should *fully* rename the Godot 3 derivations to have a 3 in the pnames and binary names, and do the same with the Godot 4 derivations as they're developed.

I think the answer is the latter, because even if people stop using Godot 3 to develop new games, old games built with Godot 3 still need to be usable.  So Godot 4 should never just replace Godot 3 in nixpkgs.

I will take your change to the name of the binary, and make it more thorough:  I will rename all the binaries and put 3 into the pnames as well.  I would suggest you, @shiryel, or @Twey do the same with v4, by setting the default.nix pname to "godot4".  Also, since the binary name has no underscore in it, I would suggest removing the underscore in the all-packages.nix entry.  I will be renaming those entries for Godot 3 to, for example, "godot3" and "godot3-export-templates".
