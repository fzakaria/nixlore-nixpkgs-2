From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2021-10-15
Date: Mon, 25 Oct 2021 08:48:02 +0000
Message-ID: <141684.c950678312@nixpkgs.nixlore.dev>
In-Reply-To: <141684@nixpkgs.nixlore.dev>
References: <141684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141684#issuecomment-950678312
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've isolated the problem to the coreutils bump.
I've reverted the first commit of this [PR](https://github.com/NixOS/nixpkgs/pull/139541/commits) on this PR and the problem of building rust binaries vanishes for me.
I would suggest reverting that commit for now a888c0d0e4b7877dab3d4ddaaa7c79d192fa4713 unless anybody has an idea of what to fix.
I'm available for testing if anybody has ideas.
The test is relatively simple. Try to build `alacritty` on darwin-x86_64. It should fail "relatively" fast with the new coreutils.
Open to suggestions if people have any.
(PS: it's weird to me but I couldn't find this commit with the github interface, even though I know it's part of this PR, it made it a little harder to figure out the problem).
I've made a PR https://github.com/NixOS/nixpkgs/pull/142836
