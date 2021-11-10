From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nassl: improve overridden openssl versions
Date: Wed, 10 Nov 2021 18:14:07 +0000
Message-ID: <144939.c965611072@nixpkgs.nixlore.dev>
In-Reply-To: <144939@nixpkgs.nixlore.dev>
References: <144939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144939#issuecomment-965611072
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The thing is, making any of those conclusions involves us making judgements ourselves what constitutes a vulnerability that is "ok". You mention that nassl inherently uses insecure connections to do its' job - sure - but some of the CVEs involved have potential consequences beyond "your crypto could be broken". What we would _not_ want is people using a vulnerable nassl and scanning a malicious site only to end up with remote (er.. local in this case) code execution without having been warned. I don't think we have the resources to be able to rule out this possibility (and reassess every time a new openssl vulnerability is revealed).

I understand your reservations though and it did hurt a bit slapping this `knownVulnerabilties` on.
