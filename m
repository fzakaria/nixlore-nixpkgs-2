From: "vamega" <vamega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutagen: Correct license
Date: Thu, 18 May 2023 15:29:24 +0000
Message-ID: <230802.c1553235117@nixpkgs.nixlore.dev>
In-Reply-To: <230802@nixpkgs.nixlore.dev>
References: <230802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230802#issuecomment-1553235117
X-GitHub-Login: vamega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't believe that is accurate, this derivation downloads the mutagen-agents from the upstream release page, and those agents contains sspl code.

I'd be happy to move the agents to a separate derivation is marked as SSPL. I think that's actually a better approach. It will let users use the build cache for the parts of the code that require compilation, and only require the users to build the agents package.

I'd be happy to work on that, but definitely going to be a little slow in doing so as I'll need to figure out how to implement something like that.

The current state however makes me believe that the license in this derivation is still incorrect, and this PR is still valid.
