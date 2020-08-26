From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nomad: 0.12.2 -> 0.12.3
Date: Wed, 26 Aug 2020 22:44:43 +0000
Message-ID: <96414.c681161455@nixpkgs.nixlore.dev>
In-Reply-To: <96414@nixpkgs.nixlore.dev>
References: <96414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96414#issuecomment-681161455
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zowoq (For reference, I'm the maintainer of this package and a former member of the Nomad Core Team). Nomad is critical infrastructure software with a lot of security sensitive aspects, building it against an _untested_ and _unsupported_ go version can cause a lot of subtle issues that aren't going to be covered by any testing we can do in NixOS, and can make it significantly harder for the upstream to reproduce when they occur on a different go version to what they are currently shipping with. This has happened in the past, and I have (personally) lost days of my life to tracking those issues down. 

Even ignoring the issues related to making upstream maintainers lives more difficult, go1.15 includes a lot of changes that could potentially cause issues with Nomad as I previously stated. Publishing untested software combinations to our users is actively pretty dangerous for these categories of applications.
