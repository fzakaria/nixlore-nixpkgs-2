From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: clean "cudatoolkit" up
Date: Wed, 18 May 2022 08:00:56 +0000
Message-ID: <173462.c1129695559@nixpkgs.nixlore.dev>
In-Reply-To: <173462@nixpkgs.nixlore.dev>
References: <173462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173462#issuecomment-1129695559
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the reason not more packages can be converted to the redist packages? Are parts from cudatoolkit missing?

We'll keep transitioning packages to the redist cuda. This is a slower process, but we can approach the desired goal (for the scope of this issue: "slim docker images") more gradually, by first pruning the old expression a little. That should be pretty easy to merge. That we can also backport, probably unlike the redist packages.

Splitting static is trivial, but establishing a common interface for runfile and redist is not. That is still desirable so that users may switch to older (`<11.4`) cuda when needed, until these cuda versions have been fully deprecated by the upstream.

Obviously, there's a hierarchy of priorities and just splitting the outputs can and should come before we've agreed on a common interface
