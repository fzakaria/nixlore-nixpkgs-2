From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: Add a read-only option for the FQDN
Date: Sun, 11 Oct 2020 20:59:59 +0000
Message-ID: <100155.c706767435@nixpkgs.nixlore.dev>
In-Reply-To: <100155@nixpkgs.nixlore.dev>
References: <100155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100155#issuecomment-706767435
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I defined a convenience `fqdn` attr like this PR in my system fork when I pulled in the original change so +1 on this change overall! I agree with @flokli's comment that since this is for convenience, I'd prefer use `fdqn` directly without checking in my own setup (where I know I always have a domain setup) - see my use cases below.

I also like @Infinisil's `throw "better error"` approach.

Since `networking.hostName` cannot be null, for modules which need to have different behavior if an fqdn does not exist, my 2c would be to prefer `if config.networking.domain == null then <fallback behavior> else config.networking.fqdn` - which is the same condition they would be checking today.

My main use case in my system configs is to to set up locations in a nginx vhost for the machine's own fqdn. I have many services that are reversed proxied to from various paths - e.g. prometheus exporters under `/prometheus`, caldav server on `/caldav`, git web server on `/git`. Another one is to let prometheus know what its external web URL is, which could also apply to other web applications. These all are generally "give me an easy reference to a DNS name that will resolve to the machine" where I prefer a hard error on lack of domain over having to check for null since a raw host name can't be resolved via DNS.
