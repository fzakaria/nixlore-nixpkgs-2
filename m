From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: don't fetch everything when given a hash
Date: Fri, 04 Feb 2022 09:03:30 +0000
Message-ID: <130040.c1029779988@nixpkgs.nixlore.dev>
In-Reply-To: <130040@nixpkgs.nixlore.dev>
References: <130040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130040#issuecomment-1029779988
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I think the problem is that the .git dir is included in the output. I'd consider that a bug though, the hash should not depend on some internal data format. I'm not even sure it stays stable anyways? I guess we only fetch a specific rev but I'm not sure git will always pack it in the exact same way there.

We can disable this optimisation when the git dir is included in the output though.
