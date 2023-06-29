From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] WIP: Python: wrap and patch using `requiredPythonModules` instead of `propagatedBuildInputs`
Date: Thu, 29 Jun 2023 10:46:52 +0000
Message-ID: <102613.c1612862834@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613#issuecomment-1612862834
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello! I think this is a great improvement.

Very often I see hundreds of python packages rebuilt without need because we don't have such patch.

It's sad that it's become so stale. Now it has more than 3000 lines of conflict.

I suggest a simpler path: just add a valid deprecation path that keeps old derivations working as usual, but supports this new way of doing it. This way, python packages can evolve gradually to adopt this new system. Also the PR won't have 3000 lines and it will be easier to review and merge. WDYT?
