From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] flutter: 3.3.3 -> 3.7.12, add Linux desktop support during development, improve wrapping, patching and determinism
Date: Sun, 16 Apr 2023 17:28:32 +0000
Message-ID: <201027.c1510437924@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027#issuecomment-1510437924
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added some features based on the ideas above. Please see an example of using them [here](https://github.com/NixOS/nixpkgs/compare/37e93f7c3b9c98eef13733f2a558194db2d1b0f6...61907402ec9266333a492ade700b3cec4203d15f), where I've converted FluffyChat back into a source-based build.

Interestingly, none of the native software that FluffyChat depends on are direct dependencies; rather, they are dependencies of Flutter plugins that FluffyChat uses. This will be the case for the majority of Flutter applications.

Now, the package dependencies are tied to the packages themselves, which means Flutter application derivations do not need to worry about them.
