From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Increase number of retries in testing
Date: Sat, 17 Dec 2022 19:23:13 +0000
Message-ID: <205983.c1356402966@nixpkgs.nixlore.dev>
In-Reply-To: <205983@nixpkgs.nixlore.dev>
References: <205983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205983#issuecomment-1356402966
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Exponential backoff is a good idea, I'll see about implementing that. I can add some logic too for guessing the required wait time by persisting the sleep time on each round.

Wrt a global timeout, one does exist and additionally [one can be defined in meta too](https://nixos.org/manual/nixpkgs/stable/#var-meta-timeout). Thanks to folks on #nixos-dev on Matrix for pointing that out.

I'll implement this tonight and see how it goes.
