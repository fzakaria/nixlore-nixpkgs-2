From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: fix builds on x86_64-darwin
Date: Thu, 29 Sep 2022 17:54:02 +0000
Message-ID: <193533.c1262618454@nixpkgs.nixlore.dev>
In-Reply-To: <193533@nixpkgs.nixlore.dev>
References: <193533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193533#issuecomment-1262618454
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 193533` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)
> 
> 1 package failed to build:
> * epgstation
> 
> 4 packages built:
> * bitwarden-cli
> * joplin
> * mastodon-bot
> * theLoungePlugins.plugins.giphy

@veprbl, do you have logs for that epgstation failure? It works in OfBorg



> FYI, we have a [patch for Node 14](https://github.com/NixOS/nixpkgs/blob/5cac465ec618cdc6e9077b447b4a5b138e482ddb/pkgs/development/web/nodejs/bypass-xcodebuild.diff) to disable the use of xcbuild (no clue why it wasn't applied to any future versions).
> 
> As part of my work on buildNpmPackage, I was going to port it to newer versions, which would (hopefully) mean that it's not required for these packages. If you'd like to do it instead, let me know -- no need to duplicate work :)

Ah, that would explain why it suddenly became required then! I was wondering but didn't really dive into it because I'm not too familiar with the Node.js ecosystem and just kinda wanted node2nix/nodePackages working again. I'll see if I can forward-port that patch real quick and test whether it fixes these builds as an alternative to adding `xcbuild` to stuff

(Also the buildNpmPackage stuff looks lovely and I can't wait for it to be available)
