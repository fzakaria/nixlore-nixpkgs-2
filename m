From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] custom-sysroot: replace preferLocalBuild with runCommandLocal
Date: Wed, 11 Aug 2021 22:47:46 +0000
Message-ID: <133195.c897210613@nixpkgs.nixlore.dev>
In-Reply-To: <133195@nixpkgs.nixlore.dev>
References: <133195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133195#issuecomment-897210613
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the core motivation was to get rid of `phases`.
`phases` itself is a whitelisting procedure when building packages.
this has one major issue: forgetting `fixupPhase`

there is a new approach by blacklisting every single phase, that is not needed. e.g. `dontConfigure = true;`

i could use the blacklisting here, but this would produce a lot of lines to prevent the usage of `phases. Therefore I did some thinking and cam up with the `runCommandLocal`, which does nearly the same thing like `preferLocalBuild` and additionally executes the few lines of code.

So overall the process does not really change, except there are fewer lines and `phases` is removed.
