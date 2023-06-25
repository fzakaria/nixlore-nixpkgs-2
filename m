From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: disable NSCD when DNSSEC validation is disabled in timesyncd
Date: Sun, 25 Jun 2023 10:59:24 +0000
Message-ID: <239201.c1606026524@nixpkgs.nixlore.dev>
In-Reply-To: <239201@nixpkgs.nixlore.dev>
References: <239201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239201#issuecomment-1606026524
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > still not grokking why you are not just using userdbd+resolved on nixos (i.e. ship nss-resolve + nss-systemd wherever you include glibc), but whatever. doubling down on nscd in 2022/2023 is so backwards, folks. In particular because glibc falls back to local NSS when nscd doesn't react after a very shot time-out. Which makes it useless for your case.
> 
> Do we know what we lack to actually do this? (also, you mentioned BDFL, what are you referring to?)

https://github.com/NixOS/nixpkgs/pull/111194 would allow us to implement this 

With bdfl i meant Eelco. He wants to come up with a solution to keep old binaries working without nscd. The linked PR is such a solution
