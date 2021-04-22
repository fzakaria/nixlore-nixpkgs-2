From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.angr: don't override unicorn
Date: Thu, 22 Apr 2021 17:33:35 +0000
Message-ID: <120113.c825049526@nixpkgs.nixlore.dev>
In-Reply-To: <120113@nixpkgs.nixlore.dev>
References: <120113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120113#issuecomment-825049526
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

but @dotlambda is correct, the issue is that if angr and another package are used in the same environment, one of them will be broken. So we should only ever use a single version of a dependency. `buildPythonApplication` gives you some more flexibility, but then you're limited to just using the commands from the package; which is still useful if that's the intended purposes (e.g. glances)
