From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl-impersonate: init at 0.5.4 and replace curl-impersonate-bin
Date: Thu, 03 Nov 2022 13:51:07 +0000
Message-ID: <194310.c1302146147@nixpkgs.nixlore.dev>
In-Reply-To: <194310@nixpkgs.nixlore.dev>
References: <194310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194310#issuecomment-1302146147
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I really think it would be a significant maintenance cost, since it couldn't just be a do-it-once-and-updates-will-not-need-changes thing because to actually get the benefit of de-vendored dependencies, like Nix-specific patches, you would need to use the nixpkgs binaries of the dependencies and not just the sources. Any implementation of that I can come up with is a much bigger patch and would need careful review for each update (and I don't like having patches that significantly diverge from upstream in nixpkgs)

Also that doesn't seem to have any practical benefits for now that I can tell (if upstream falls way behind on version numbers of these dependencies, then I will declare it dead and mark the package insecure, to alleviate that concern)

I just pushed an update that avoids using flake features in the update script and does not redownload all dependencies if the version number did not actually change, making it faster in that case

Are there any other comments or review items before this can be merged?
