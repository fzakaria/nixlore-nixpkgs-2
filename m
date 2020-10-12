From: "zeri42" <zeri42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zeroad/0ad crashes when starting
Date: Mon, 12 Oct 2020 20:38:18 +0000
Message-ID: <100256.c707334267@nixpkgs.nixlore.dev>
In-Reply-To: <100256@nixpkgs.nixlore.dev>
References: <100256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100256#issuecomment-707334267
X-GitHub-Login: zeri42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok problem solved it was the cache.cpp patch but the patch I found was outdated and overspecific (whole file contents vs. 2 lines changed) Ithis issue can be closed now. If somebody else has the same problem the easiest hotfix is adding
    sed -e 's|ENSURE|//ENSURE|g' -i source/lib/sysdep/arch/x86_x64/cache.cpp
in game.nix. If somebody wants to give me a pointer how to make a cool overlay? (not sure about terminology) like nix-shell -p zeroad.rhyzenpatch I would create a proper patch and pull request.
