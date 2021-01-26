From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] home-assistant: mark as insecure
Date: Tue, 26 Jan 2021 13:56:43 +0000
Message-ID: <110848.c767557087@nixpkgs.nixlore.dev>
In-Reply-To: <110848@nixpkgs.nixlore.dev>
References: <110848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110848#issuecomment-767557087
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The home-assistant package is *not* insecure by itself, it requires vulnerable third-party components, which are not even packaged in nixpkgs, to be installed, to be vulnerable. I guess it is fine to make endusers aware of that blog post and acknowledge it by permitting it explicitly.

<s>The upstream added a few heuristics¹ in 2021.1.3 to prevent obvious abuse, but also most of the vulnerabilities found in those third-party components have been addressed. I wonder if we should just try and backport the patch instead?</s> On second thought, this does not seem like a sensible idea. Nobody should really rely on the stable home-assistant package.

[1] https://patch-diff.githubusercontent.com/raw/home-assistant/core/pull/45179.patch
