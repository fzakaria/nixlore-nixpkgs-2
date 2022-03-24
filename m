From: "wh0" <wh0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't build mime-types in stable 21.11
Date: Thu, 24 Mar 2022 16:27:02 +0000
Message-ID: <164680.c1077809807@nixpkgs.nixlore.dev>
In-Reply-To: <164680@nixpkgs.nixlore.dev>
References: <164680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164680#issuecomment-1077809807
X-GitHub-Login: wh0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Late followup:

@dylex, nice find on a surviving copy! It did work out.

@SuperSandro2000, thanks for the suggestion. I didn't need to use the overlay system after all.

This is a fixed-output derivation, so it sufficed to create a copy of the mime-types/default.nix file, edit the URL, and build that. Then the rest of nixpkgs can use the output from that--in the same store path as the original would have built--without any modifications.

What would be the preference for fixing this in nixpkgs? Shall I open a PR to swap in that URL?
