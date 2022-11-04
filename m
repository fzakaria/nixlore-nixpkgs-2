From: "njaremko" <njaremko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ruby 2.x GC.enable_stats shouldn't be there
Date: Fri, 04 Nov 2022 19:15:07 +0000
Message-ID: <199444.c1304049073@nixpkgs.nixlore.dev>
In-Reply-To: <199444@nixpkgs.nixlore.dev>
References: <199444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199444#issuecomment-1304049073
X-GitHub-Login: njaremko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that the patch set adds a method to the GC that only exists in stock Ruby 1.x and was removed from Ruby 2.x.  In this case `barnes` is trying to hook into the GC for stats reporting, and it checks if the GC responds to a Ruby 1.x method to determine how it should hook into the GC, which I think isn't ideal, but it's reasonable.

If they want to add additional methods to Ruby, they shouldn't reuse deprecated method names. I'm all for having the patches available as an option in the derivation, but they shouldn't be enabled by default. People expect to be getting stock ruby with minimal, nix specific, patching to get it to build and work correctly, but that's not what they get by default.
