From: "cumber" <cumber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundlerEnv fails if Gemfile uses File.read to read ruby version from .ruby-version
Date: Fri, 15 Mar 2024 02:26:24 +0000
Message-ID: <181693.c1998830642@nixpkgs.nixlore.dev>
In-Reply-To: <181693@nixpkgs.nixlore.dev>
References: <181693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181693#issuecomment-1998830642
X-GitHub-Login: cumber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delayed response @PuercoPop; yes, I can confirm this works, when I update to a new enough nixpkgs.

The way the arguments are handled made it a bit hard to find the right nixpkgs commit (I'm having unrelated difficulties upgrading very far beyond the current nixpkgs pin in this project), since `extraConfigPaths` doesn't appear as an explicit argument to the `bundlerEnv` function. It's accepted via `args@{ <explicit-args>, ... }` and passed through to a function in a different file, which also accepts all arguments, meaning that passing `extraConfigPaths` before that feature was implemented just silently does nothing.

It might be better for traceability if `extraConfigPaths` was an explicit argument to `bundlerEnv`, but of course that's not going to fix the old versions where that was a obstacle.

I'm happy that this issue is resolved, anyway.
