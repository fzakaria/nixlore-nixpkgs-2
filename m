From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stm32cubemx: 6.0.1 -> 6.2.1
Date: Fri, 23 Apr 2021 13:46:00 +0000
Message-ID: <120341.c825669731@nixpkgs.nixlore.dev>
In-Reply-To: <120341@nixpkgs.nixlore.dev>
References: <120341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120341#issuecomment-825669731
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is now a bundled JRE, should we use it?

I think we should strongly prefer the nixpkgs-packaged JRE. (in particular cases, if upstream feels strongly we should be using their version (or even have patched it), we could consider packaging theirs - that should be rare exceptions though IMHO).

> it seems like CubeMX doesn't work with the newer OpenJDK16, which contains the JRE on master. OpenJDK 15 works, though.

So 6.0.1 worked with jdk16 but 6.2.1 doesn't? I'd probably report this issue upstream, and first try if falling back to the last LTS (jdk11) ork. If it doesn't I guess we could consider `adoptopenjdk-hotspot-bin-15`.
