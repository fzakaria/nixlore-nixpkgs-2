From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 3.25.1 -> 3.25.2
Date: Wed, 08 Feb 2023 20:50:15 +0000
Message-ID: <215366.c1423222018@nixpkgs.nixlore.dev>
In-Reply-To: <215366@nixpkgs.nixlore.dev>
References: <215366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215366#issuecomment-1423222018
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although some sort of testing is obviously important, there is no need to run nixpkgs-review on packages that require this many rebuilds. This is part of the reason `staging` exists. When `staging` gets merged into `staging-next`, it is likely that  there are a fair amount of newly broken packages, precisely because base package updates may cause unexpected problems and no one can run nixpkgs-review on every such change. Then there is a stabilization period where CI tries to build Nixpkgs in full so that maintainers may notice "important" broken packages and manually fix them (which is why the `cmake` upgrade hasn't reached you yet!).
